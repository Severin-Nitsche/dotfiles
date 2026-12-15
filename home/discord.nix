{ pkgs, ... }: {

  imports = [];

  options = {};

  config = {
    programs.vesktop.enable = true;
    programs.vesktop.settings = {
      discordBranch = "stable";
    };
    programs.vesktop.vencord.useSystem = true;
    programs.vesktop.vencord.settings = {
      autoUpdate = false;
      autoUpdateNotification = false;
      notifyAboutUpdates = false;
      plugins = {
        AlwaysTrust.enabled = true;
        BiggerStreamPreview.enabled = true;
        ClearURLs.enabled = true;
        CopyFileContents.enabled = true;
        FakeNitro.enabled = true;
        IrcColors = {
          enabled = true;
          lightness = 75;
        };
        MemberCount.enabled = true;
        SilentTyping.enabled = true;
        SpotifyControls.enabled = true;
        SpotifyShareCommands.enabled = true;
        VoiceDownload.enabled = true;
        VoiceMessages.enabled = true;
        YoutubeAdblock.enabled = true;
      };
    };
  };
}
