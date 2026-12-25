{
    den.default.homeManager = {lib, ...}: let
        inherit (lib) mkOption types;
    in {
        options.my.browser = {
            searchEngines = mkOption {
                description = "Search engines keyed by shortcut; url uses %s for the query.";
                default = {};
                type = types.attrsOf (types.submodule {
                    options = {
                        url = mkOption {type = types.str;};
                        name = mkOption {
                            type = types.str;
                            default = "";
                        };
                    };
                });
            };
            defaultSearchEngine = mkOption {
                type = types.str;
                default = "";
                description = "Shortcut of the engine used for bare queries.";
            };
            extensions = mkOption {
                type = types.listOf types.package;
                default = [];
                description = "Extra addons for every browser profile.";
            };
            themedSites = mkOption {
                type = types.listOf types.str;
                default = [];
                description = "Websites restyled in the desktop's live colours, by their catppuccin/userstyles name (styles/<name>).";
            };
        };
    };
}
