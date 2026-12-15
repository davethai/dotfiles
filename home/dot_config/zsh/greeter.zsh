# Terminal greeter. Shared — sourced by ~/.zshrc AND ~/.bashrc.
# Renders ~/.config/zsh/logo.png on shell start if chafa + the image exist.
# chafa auto-detects the terminal's graphics support (Kitty protocol where supported,
# Windows Terminal → Sixel, else Unicode blocks) and honors PNG transparency,
# so the see-through areas show your terminal background.
# Rex speaks the Kitty graphics protocol but chafa doesn't recognize it yet
# (it falls back to pixelated blocks), so force the Kitty format there.
#
# Add your own art:  cp logo.png ~/.config/zsh/logo.png && chezmoi add ~/.config/zsh/logo.png
# Size: --scale 1.0 ≈ the image's native pixel size; lower (e.g. 0.5) = smaller.
# Show only on login shells instead of every tab: change `*i*` test to `-o login`.
# Skipped in VS Code's terminal — it only does the low-res block fallback. (To
# show it there too: set "terminal.integrated.enableImages": true in VS Code and
# change the command to `chafa -f sixels --scale 1.0`.)
if [[ $- == *i* ]] && command -v chafa &>/dev/null && [[ "$TERM_PROGRAM" != "vscode" ]]; then
  _logo="$HOME/.config/zsh/logo.png"
  _fmt=()
  [[ "$TERM_PROGRAM" == "rex" ]] && _fmt=(-f kitty)
  [[ -f "$_logo" ]] && chafa "${_fmt[@]}" --scale 1.0 "$_logo"
  unset _logo _fmt
fi
