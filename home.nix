{config, pkgs, ...};

{
  home.username = "dawn";
  home.homeDirectory = "/home/dawn";
  home.stateVersion = "25.11";

  programs.bash = {
    enable = true;
    shellAliases = {
      testingtesting = "echo test works !! hooray!";
    };
  };
}
