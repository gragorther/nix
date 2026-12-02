{
  programs.uv = {
    enable = true;
    python = rec {
      versions = [ "3.13.5" ];
      default = versions;
    };
  };
}
