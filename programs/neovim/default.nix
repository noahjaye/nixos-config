{
  config,
  lib,
  pkgs,
  ...
}:

{
  programs.neovim = {
    enable = true;
    coc = {
      enable = true;
    };
  };
}
