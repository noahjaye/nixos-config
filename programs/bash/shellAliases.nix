{
  #important
  fuck = "echo you";
  nrs = "snr";
  zoom = " powerprofilesctl launch --profile performance --reason \"generic and unknowable speed\" ";
  ncg = "zoom sudo nix-collect-garbage";
  #radar
  snr = "zoom sudo nixos-rebuild switch";
  snore = "ga && snr && sres";
  #git
  ga = "git add .";
  gs = "git status -s";
  gss = "git status";
  gl = "git log --oneline";
  gll = "git log";
  glf = "gl --folow --";
  gc = "git commit -m";
  gp = "git push";
  gwi = "git switch";
  gso = "git show";
  gd = "git diff";
  gds = "git diff --staged";
  # ripgrep
  rgnh = "rg --no-ignore --hidden";
  rg = "rg --color=always -i -n --heading";
  rgg = "command rg";
  fz = "fzf --ansi";
  rgzn = "rgz --hidden --no-ignore";
  #rusty
  cb = "zoom cargo build";
  cr = "zoom cargo run";
  cbr = "zoom cargo build --release";
  #wlclip
  p = "pwd | wl-copy";
  P = ''cd "$(wp)"'';
  dp = ''$(wp)'';
  #flakes
  nf = "nix flake";
  nd = "nix develop";
  # code
  c = "code -r .";
  # copy
  wc = "wl-copy";
  wp = "wl-paste";
  # snow
  snow = "shutdown now";
  sres = "reboot";
  sus = "systemctl suspend";
  # cls
  cl = "clear && ls";
}
