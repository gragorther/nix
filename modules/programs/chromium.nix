{ pkgs, ... }: {

  programs.chromium = {
    enable = true;
    dictionaries = with pkgs; [
      hunspellDictsChromium.en_GB

      (hunspellDictsChromium.mkDictFromChromium {
        shortName = "sl-si";
        dictFileName = "sl-SI-3-0.bdic";
        shortDescription = "Slovenian (Slovenia)";
      })
    ];

    commandLineArgs = [ "--ozone-platform-hint=auto" ];
  };
}
