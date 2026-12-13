{ pkgs, ... }:

let
  toucher = pkgs.writeShellApplication {
    name = "toucher";
    runtimeInputs = [ pkgs.coreutils ];
    text = builtins.readFile ./toucher;
  };
in
{
  systemd.user.services.obsidian-committer = {
    description = "Commits my obsidian every 10 minutes";
    wantedBy = [ "default.target" ];
    serviceConfig = {
      Type = "exec";
      ExecStart = "${toucher}/bin/toucher";
    };
  };
}
