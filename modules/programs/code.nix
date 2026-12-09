{ pkgs, ... }: {
  programs.vscodium = {
    enable = true;

    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        jnoortheen.nix-ide
        haskell.haskell
        llvm-vs-code-extensions.vscode-clangd
        release-candidate.vscode-scheme-repl
        detachhead.basedpyright
        charliermarsh.ruff
      ];

      userSettings = {
        "C_Cpp.intelliSenseEngine" = "default";
        "workbench.startupEditor" = "none";

        # Use BasedPyright as the Python language server.
        "python.languageServer" = "None";
        "basedpyright.analysis.logLevel" = "Information";

        # Use Ruff for formatting Python.
        "[python]" = {
          "editor.defaultFormatter" = "charliermarsh.ruff";
          "editor.formatOnSave" = true;
          "editor.codeActionsOnSave" = {
            "source.fixAll" = "explicit";
            "source.organizeImports" = "explicit";
          };
        };
        "basedpyright.importStrategy" = "useBundled";

        "nix.enableLanguageServer" = true;
        "nix.formatterPath" = "nixfmt";
        "nix.serverPath" = "nixd";

        "editor.formatOnSave" = true;
      };
    };
  };
}
