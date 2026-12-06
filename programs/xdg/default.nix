{
  config,
  lib,
  pkgs,
  ...
}:

let
  terminals = {
    web-term = {
      FX_PROFILE = "default";
    };
    cod-term = {
      FX_REMOTE = "fx-cod";
      FX_PROFILE = "cod";
    };
    nix-term = {
      FX_PROFILE = "default";
    };
  };

  tmuxEnvFlags =
    env: lib.concatStringsSep " " (lib.mapAttrsToList (k: v: "-e ${k}=${v}") env);

  startLayout = pkgs.writeShellScript "start-layout" ''
    sudo powerprofilesctl launch --profile performance --reason "ts startup was so slow"

    konsole --separate --profile web-term --title web-term &
    firefox --new-window &

    MOZ_APP_REMOTINGNAME=fx-cod firefox --new-instance -P cod \
      --name fx-cod --class fx-cod --new-window &

    obsidian &
    code &

    konsole --separate --profile cod-term --title cod-term \
      --workdir /home/noahjaye/projects --hide-menubar --hide-tabbar &

    konsole --separate --profile nix-term --title nix-term --workdir /etc/nixos &

    kate /etc/nixos/flake.nix /etc/nixos/configuration.nix /etc/nixos/home.nix

    powerprofilesctl set power-saver
  '';
in
{
  xdg.dataFile =
    lib.mapAttrs'
      (
        n: env:
        lib.nameValuePair "konsole/${n}.profile" {
          text = ''
            [General]
            Name=${n}
            Parent=FALLBACK/
            Command=tmux new-session -A -s ${n} ${tmuxEnvFlags env}
            LocalTabTitleFormat=${n}
            RemoteTabTitleFormat=${n}
          '';
        }
      )
      terminals
    # it was yelling
    // {
      "kwin/scripts/quadrantfocus".source = ../quadrantfocus;
    };

  xdg.configFile."autostart/window-layout.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=Window layout
    Exec=${startLayout}
  '';
}
