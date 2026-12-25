{ lib }:
let
hookFiles = builtins.filter
    (path: baseNameOf path == "initHook.nix")
    (lib.filesystem.listFilesRecursive ../../programs);
# import is a function!
programHooks = lib.concatMapStringsSep "\n" import (hookFiles ++ [./shellPrompt.nix]);

baseString = ''
  source "$(command -v complete_alias)"
  complete -F _complete_alias "''${!BASH_ALIASES[@]}"
  FIGNORE=".lock:.o:.direnv:.git"  
'';
in 
lib.mkAfter (baseString + "\n" + programHooks)
