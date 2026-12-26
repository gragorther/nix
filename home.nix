{
  config,
  pkgs,
  osConfig,
  lib,
  pkgs-pr,
  ...
}:
let
  me = {
    email = "gregor@gregtech.eu";
  };
  firefox_desktop = pkgs.runCommand "firefox-desktop" { } ''
    sed '/^StartupWMClass=firefox$/d' \
      ${pkgs.firefox}/share/applications/firefox.desktop > "$out"
  '';
  #  lib = pkgs.lib;
  dedrmTools = pkgs.fetchzip {
    url = "https://github.com/noDRM/DeDRM_tools/releases/download/v10.0.9/DeDRM_tools_10.0.9.zip";
    stripRoot = false;
    hash = "sha256-3gMzURkI6U7tU3CDiK4Y81xGH0YxrMIVt2dt3JRpih4=";
  };

  calibrePlugins = pkgs.runCommand "calibre-dedrm-plugin" { } ''
    mkdir -p "$out"
    ln -s ${dedrmTools}/DeDRM_plugin.zip "$out/DeDRM_plugin.zip"
  '';

  chromiumDesktop = "chromium-browser.desktop";
  git_credential_oauth = pkgs.git-credential-oauth.overrideAttrs (
    finalAttrs: prevAttrs: {
      version = "0.18.2";

      src = pkgs.fetchFromGitHub {
        owner = "hickford";
        repo = "git-credential-oauth";
        rev = "v${finalAttrs.version}";
        hash = "sha256-f7epctqXqtY2qaEBGOjwUhblDDugk56NLDTTTzyZy90=";
      };

      vendorHash = "sha256-ActdfhT4SOWFjXz9XXx1AAnfRQbdTeID79dI8L+WuIc=";
    }
  );
in
{

  imports = lib.filesystem.listFilesRecursive ./modules;
  #  imports = [ pkgs.prismix.homeModules.default ];
  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "26.05";
  home.packages =
    with pkgs;
    [

      sl
      xeyes
      ruff
      #ladybird
      traceroute
      steamcmd
      calc
      tor-browser
      kdePackages.isoimagewriter
      kdePackages.ghostwriter
      #    logseq
      ncdu
      ente-desktop
      bitwarden-cli
      bitwarden-desktop
      feishin
      openssl
      signal-desktop
      gparted
      #    prismlauncher
      whois
      ghc
      cabal-install
      haskell-language-server
      haskellPackages.hlint
      libreoffice-qt
      hunspell
      mpv
      nixfmt
      nixd
      dig
      bat
    ]
    ++ [
      pkgs-pr.logseq_2
    ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = [ chromiumDesktop ];
      "application/xhtml+xml" = chromiumDesktop;
      "x-scheme-handler/http" = chromiumDesktop;
      "x-scheme-handler/https" = chromiumDesktop;
      "x-scheme-handler/about" = chromiumDesktop;
      "x-scheme-handler/unknown" = chromiumDesktop;
      "x-scheme-handler/mailto" = "thunderbird.desktop";
      "message/rfc822" = "thunderbird.desktop";
    };
  };
  programs = {
    calibre = {

      package = pkgs.calibre.override {
        speechSupport = false;
      };
      enable = true;
      plugins = [
        calibrePlugins
      ];
    };
    rbw.enable = true;
    git-credential-oauth = {
      enable = true;
      package = git_credential_oauth;
    };
    git = {
      enable = true;
      settings = {
        user = {
          name = osConfig.users.users.gregor.description;
          email = me.email;
        };
        safe.directory = [ "/etc/nixos" ];
      };
    };
    firefox = {
      enable = true;
    };
    #    thunderbird = {
    #      enable = true;
    #      profiles.main = {
    #        isDefault = true;
    #        settings = {
    #          "extensions.autoDisableScopes" = 0;
    #        };
    #      };
    #    };
  };
  programs.bash.enable = true;
  home.sessionVariables = {
    SSH_AUTH_SOCK = "/home/gregor/.bitwarden-ssh-agent.sock";
    DEFAULT_BROWSER = lib.getExe pkgs.chromium;
  };
  xdg.dataFile."applications/firefox.desktop".source = firefox_desktop;
}
