{
    flake.templates = rec {
        default = simple;

        python = {
            path = ../../templates/python;
            description = "python development template";
            welcomeText = ''
                This template is a minimal python development template, that uses pytest for testing and pyproject for the project structure.
            '';
        };

        simple = {
            path = ../../templates/simple;
            description = "simple dev environment with no pre-installed packages";
            welcomeText = ''
                This template is a basic dev environment with no pre-installed packages.
                Add your own packages to the devShells.default package list.
            '';
        };

        slidev = {
            path = ../../templates/slidev;
            description = "slidev presentation template";
            welcomeText = ''
                This template is a slidev presentation template.
                Make sure to update the dependencies before using it.
            '';
        };

        typst = {
            path = ../../templates/typst;
            description = "typst development template using typix";
            welcomeText = ''
                This template is a typst development environment using typix for getting started. For more information, have a look at the typix documentation.
            '';
        };
    };
}
