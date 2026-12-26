{
    den.aspects.home-vpn.nixos = {
        config,
        lib,
        pkgs,
        ...
    }: let
        interface = "wghome";
        env = "/run/home-vpn/env";
        toEnv = pkgs.writeShellApplication {
            name = "home-vpn-env";
            runtimeInputs = [pkgs.gawk];
            text = ''
                umask 077
                awk '
                    function trim(s) { gsub(/^[ \t]+|[ \t]+$/, "", s); return s }
                    function add(name, value) { list[name] = list[name] (list[name] == "" ? "" : ";") value }
                    /^[ \t]*[#;]/ || !/=/ { next }
                    {
                        key = trim(substr($0, 1, index($0, "=") - 1))
                        value = trim(substr($0, index($0, "=") + 1))
                    }
                    key == "PrivateKey" { print "WG_PRIVATE_KEY=" value }
                    key == "PublicKey" { print "WG_PEER_PUBLIC_KEY=" value }
                    key == "PresharedKey" { print "WG_PRESHARED_KEY=" value }
                    key == "Endpoint" { print "WG_ENDPOINT=" value }
                    key == "Address" || key == "DNS" || key == "AllowedIPs" {
                        n = split(value, items, /[ \t]*,[ \t]*/)
                        for (i = 1; i <= n; i++) {
                            if (items[i] ~ /^[0-9.]+(\/[0-9]+)?$/) add(key, items[i])
                            else if (key == "DNS" && items[i] !~ /:/) add("search", items[i])
                        }
                    }
                    END {
                        split(list["Address"], address, ";")
                        print "WG_ADDRESS=" address[1]
                        split(list["DNS"], dns, ";")
                        print "WG_DNS=" dns[1]
                        print "WG_DNS_SEARCH=" list["search"]
                        print "WG_ALLOWED_IPS=" list["AllowedIPs"]
                    }
                ' "$1" > "$2"
            '';
        };
        reresolve = pkgs.writeShellApplication {
            name = "home-vpn-reresolve";
            runtimeInputs = with pkgs; [
                coreutils
                gawk
                dnsutils
                gnugrep
                gnused
                iproute2
                networkmanager
                wireguard-tools
            ];
            text = ''
                host=''${WG_ENDPOINT%:*}
                port=''${WG_ENDPOINT##*:}
                format() {
                    if [[ $1 == *:* ]]; then echo "[$1]:$port"; else echo "$1:$port"; fi
                }
                lookup() {
                    local uplink server family ipf answer servers families=(A AAAA)
                    uplink=$({
                        ip -o -4 route show default table main
                        ip -o -6 route show default table main
                    } | awk '{for (i = 1; i < NF; i++) if ($i == "dev" && $(i + 1) != "${interface}") {print $(i + 1); exit}}')
                    [[ -z $(ip -o -4 route show default table main) ]] && families=(AAAA A)
                    [[ -n $uplink ]] || return 0
                    mapfile -t servers < <(nmcli -g IP4.DNS,IP6.DNS device show "$uplink" | tr '|' '\n' | sed 's/\\:/:/g; s/^ *//; s/ *$//' | grep -vE '^$|^fe80|%')
                    for family in "''${families[@]}"; do
                        for server in "''${servers[@]}"; do
                            if [[ $server == *:* ]]; then ipf=-6; else ipf=-4; fi
                            ip "$ipf" rule add to "$server" lookup main priority 31000 2>/dev/null || true
                            answer=$(dig +short +time=2 +tries=1 "@$server" "$host" "$family" | grep -E '^[0-9a-fA-F.:]+$' || true)
                            ip "$ipf" rule del to "$server" lookup main priority 31000 2>/dev/null || true
                            if [[ -n $answer ]]; then
                                echo "$answer"
                                break
                            fi
                        done
                    done
                }
                addresses=()
                refresh() {
                    local resolved
                    mapfile -t resolved < <(lookup)
                    if ((''${#resolved[@]})); then
                        addresses=("''${resolved[@]}")
                        printf '%s\n' "''${addresses[@]}" > "$STATE_DIRECTORY/addresses"
                    elif ! ((''${#addresses[@]})) && [[ -s $STATE_DIRECTORY/addresses ]]; then
                        mapfile -t addresses < "$STATE_DIRECTORY/addresses"
                    fi
                    ((''${#addresses[@]}))
                }
                apply() {
                    echo "endpoint $1"
                    wg set ${interface} peer "$WG_PEER_PUBLIC_KEY" endpoint "$1"
                }
                until refresh; do
                    echo "cannot resolve $host yet, retrying"
                    sleep 2
                done
                apply "$(format "''${addresses[0]}")"
                while sleep 30; do
                    handshake=$(wg show ${interface} latest-handshakes | awk '{print $2}')
                    (($(date +%s) - ''${handshake:-0} > 135)) || continue
                    refresh || continue
                    current=$(wg show ${interface} endpoints | awk '{print $2}')
                    next=''${addresses[0]}
                    for i in "''${!addresses[@]}"; do
                        if [[ $(format "''${addresses[i]}") == "$current" ]]; then
                            next=''${addresses[(i + 1) % ''${#addresses[@]}]}
                        fi
                    done
                    if [[ $(format "$next") != "$current" ]]; then
                        echo "handshake stale since $current"
                        apply "$(format "$next")"
                    fi
                done
            '';
        };
        debug = pkgs.writeShellApplication {
            name = "home-vpn-debug";
            runtimeInputs = with pkgs; [
                coreutils
                gawk
                gnugrep
                getent
                iproute2
                iputils
                networkmanager
                config.systemd.package
                wireguard-tools
            ];
            text = ''
                report=/home/''${SUDO_USER:-root}/vpn-debug.txt
                since=$(date '+%Y-%m-%d %H:%M:%S')
                section() { printf '\n== %s\n' "$*"; }
                state() {
                    section "wg $1"
                    wg show ${interface} endpoints | awk '{print "endpoint", $2}'
                    wg show ${interface} latest-handshakes | awk '{print "handshake", ($2 ? systime() - $2 "s ago" : "never")}'
                    wg show ${interface} transfer | awk '{print "rx", $2, "tx", $3}'
                    section "ping 192.168.178.1 ($1)"
                    ping -c3 -W2 192.168.178.1 | tail -2 || true
                }
                trap 'nmcli connection down home-vpn >/dev/null 2>&1 || true' EXIT
                nmcli connection down home-vpn >/dev/null 2>&1 || true
                sleep 2
                {
                    echo "home-vpn debug $since"
                    section uplink
                    ip -o route show default table main
                    ip -o -6 route show default table main
                    ip -o -4 addr show | awk '$2 != "lo" {print $2, $4}'
                    section endpoint
                    host=$(awk -F= '$1 == "WG_ENDPOINT" {print $2}' ${env})
                    echo "$host"
                    getent ahosts "''${host%:*}" | awk '$2 == "STREAM" {print $1}' || echo "lookup failed"
                    section "vpn-start"
                    nmcli connection up home-vpn 2>&1 || true
                    sleep 10
                    state 10s
                    section "resolvectl wghome"
                    resolvectl status ${interface} 2>&1 || true
                    timeout 8 resolvectl query fritz.box 2>&1 || echo "query timed out"
                    section "endpoint service"
                    systemctl status --no-pager --lines=15 home-vpn-reresolve 2>&1 || true
                    section rules
                    ip rule
                    ip route show table all | grep ${interface} || true
                    echo "waiting 150s for the endpoint rotation check, do not cancel" >&2
                    sleep 150
                    state 160s
                    section journal
                    journalctl -b --since "$since" --no-pager -u NetworkManager -u home-vpn-reresolve | grep -iE '${interface}|home-vpn|wireguard|error|warn' | tail -40
                    journalctl -k -b --since "$since" --no-pager | grep -iE 'rpfilter|refused|drop' | tail -10
                } 2>&1 | tee "$report"
                chown "''${SUDO_USER:-root}": "$report"
                echo "report written to $report"
            '';
        };
    in {
        options.my.homeVpn.configFile = lib.mkOption {
            type = lib.types.path;
            description = "sops-encrypted (binary) WireGuard config as exported by the Fritz!Box.";
        };

        config = {
            sops.secrets.home-vpn = {
                sopsFile = config.my.homeVpn.configFile;
                format = "binary";
                restartUnits = [
                    "home-vpn-env.service"
                    "NetworkManager-ensure-profiles.service"
                ];
            };

            services.resolved.enable = true;

            systemd.services = {
                home-vpn-env = {
                    description = "Convert the home VPN WireGuard config for NetworkManager";
                    serviceConfig = {
                        Type = "oneshot";
                        RemainAfterExit = true;
                        RuntimeDirectory = "home-vpn";
                        RuntimeDirectoryMode = "0700";
                        ExecStart = "${lib.getExe toEnv} ${config.sops.secrets.home-vpn.path} ${env}";
                    };
                };

                NetworkManager-ensure-profiles = {
                    requires = ["home-vpn-env.service"];
                    after = ["home-vpn-env.service"];
                };

                home-vpn-reresolve = {
                    description = "Set the home VPN endpoint, IPv4 first, and rotate it while the handshake is stale";
                    requires = ["home-vpn-env.service"];
                    after = ["home-vpn-env.service"];
                    serviceConfig = {
                        ExecStart = lib.getExe reresolve;
                        EnvironmentFile = env;
                        Restart = "on-failure";
                        StateDirectory = "home-vpn";
                    };
                };
            };

            networking.networkmanager.dispatcherScripts = [
                {
                    type = "basic";
                    source = pkgs.writeShellScript "home-vpn-dispatcher" ''
                        [ "$1" = ${interface} ] || exit 0
                        case "$2" in
                            up) ${config.systemd.package}/bin/systemctl start home-vpn-reresolve.service ;;
                            down | pre-down) ${config.systemd.package}/bin/systemctl stop home-vpn-reresolve.service ;;
                        esac
                    '';
                }
            ];

            networking.networkmanager.ensureProfiles = {
                environmentFiles = [env];
                profiles.home-vpn = {
                    connection = {
                        id = "home-vpn";
                        type = "wireguard";
                        interface-name = interface;
                        autoconnect = false;
                    };
                    wireguard = {
                        private-key = "$WG_PRIVATE_KEY";
                        mtu = 1280;
                    };
                    "wireguard-peer.$WG_PEER_PUBLIC_KEY" = {
                        allowed-ips = "$WG_ALLOWED_IPS";
                        preshared-key = "$WG_PRESHARED_KEY";
                        preshared-key-flags = 0;
                        persistent-keepalive = 25;
                    };
                    ipv4 = {
                        method = "manual";
                        address1 = "$WG_ADDRESS";
                        dns = "$WG_DNS";
                        dns-search = "~.;$WG_DNS_SEARCH";
                    };
                    ipv6.method = "disabled";
                };
            };

            environment.shellAliases = {
                vpn-start = "nmcli connection up home-vpn";
                vpn-stop = "nmcli connection down home-vpn";
                vpn-status = "sudo ${lib.getExe pkgs.wireguard-tools} show ${interface}";
                vpn-debug = "sudo ${lib.getExe debug}";
            };
        };
    };
}
