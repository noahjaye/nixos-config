{
	if [ -t 0 ]; then
	rg --color=always --line-number --no-heading --sort path \
   --field-match-separator '\t' "$@"
   	else 
	  cat
	fi
} |
  awk '
    BEGIN {
      FS = "\t"
      ESC = sprintf("%c", 27)
      strip = ESC "\\[[0-9;]*m"
      DIM = ESC "[2m"; MAG = ESC "[35m"; GRN = ESC "[32m"; RST = ESC "[0m"
    }
    {
      t1 = index($0, "\t")
      if (t1 == 0) { print; next }
      rest = substr($0, t1 + 1)
      t2 = index(rest, "\t")
      if (t2 == 0) { print; next }

      path = substr($0, 1, t1 - 1);   gsub(strip, "", path)
      line = substr(rest, 1, t2 - 1); gsub(strip, "", line)
      # text = substr(rest, t2 + 1)

      if (path == prev) {
        shown = DIM "↳" RST
      } else {
        m = (length(path) < length(prev)) ? length(path) : length(prev)
        n = 0
        while (n < m && substr(path, n + 1, 1) == substr(prev, n + 1, 1)) n++
        while (n > 0 && substr(path, n, 1) != "/") n--
        shown = (n > 0 ? DIM "…/" RST : "") MAG substr(path, n + 1) RST
      }

      printf "%s\t%s\t%s:%s%s%s\n", path, line, shown, GRN, line, RST
      prev = path
    }
  ' |
fzf --ansi --delimiter '\t' --with-nth 3 --layout=reverse-list \
    --preview 'bat --color=always --style=numbers --highlight-line {2} {1}' \
    --preview-window 'right,70%,wrap,border-top,+{2}/3' \
    --preview-label-pos 2 \
    --bind 'focus:transform-preview-label:echo " {1} "' || true
