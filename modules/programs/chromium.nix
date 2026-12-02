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
    extensions = [
      "ddkjiahejlhfcafbddmgiahcphecmpfh" # ublock origin lite
      "nngceckbapebfimnlniiiahkandclblb" # bitwarden
      "fkagelmloambgokoeokbpihmgpkbgbfm" # indie wiki buddy
      #"edibdbjcniadpccecjdfdjjppcpchdlm" # I still don't care about cookies
    ];

    commandLineArgs = [ "--ozone-platform-hint=auto" ];
  };
}
