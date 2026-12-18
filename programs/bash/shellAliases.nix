let
  # ssh to https
  toHttps = ''sed -E 's#^(ssh://)?git@([^:/]+)[:/](.+)$#https://\2/\3#; s#\.git$##' '';

  # I love fzf
  pickRemoteUrl = ''git config --get-regexp '^remote\..*\.url' | awk '{sub(/^remote\./,"",$1); sub(/\.url$/,"",$1); print $1, $2}' | fzf -1 -0 --prompt='remote> ' | awk '{print $2}' '';
in
{
  #important
  fuck = "echo you";
  nrs = "snr";
  zoom = " powerprofilesctl launch --profile performance --reason \"generic and unknowable speed\" ";
  ncg = "zoom sudo nix-collect-garbage";
  fx = ''env ''${FX_REMOTE:+MOZ_APP_REMOTINGNAME=$FX_REMOTE} firefox ''${FX_PROFILE:+-P "$FX_PROFILE"} --new-tab'';
  #radar
  snr = "zoom sudo nixos-rebuild switch";
  snore = "ga && snr && sres";
  #git
  ga = "git add .";
  gs = "git status -s";
  gss = "git status";
  gl = "git log --oneline";
  gll = "git log";
  glf = "gl --follow";
  gc = "git commit -m";
  gp = "git push";
  gwi = "git switch";
  gso = "git show";
  gd = "git diff";
  gds = "git diff --staged";
  gurl = pickRemoteUrl;
  gro  = "${pickRemoteUrl} | ${toHttps}";
  gop  = ''fx "$(gro)"'';
  groc = "gro | wc";
  # ripgrep
  rgnh = "rg --no-ignore --hidden";
  rg = "rg --color=always -i -n --heading";
  rgg = "command rg";
  fz = "fzf --ansi";
  rgznh = "rgz --hidden --no-ignore";
  tbat = "tee | bat";
  #rusty
  cb = "zoom cargo build";
  cr = "zoom cargo run";
  cbr = "zoom cargo build --release";
  ck  = "zoom cargo check";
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
  wct = "tee | wc";
  wp = "wl-paste";
  # snow
  snow = "shutdown now";
  sres = "reboot";
  sus = "systemctl suspend";
  # cls
  cl = "clear && ls";
}
