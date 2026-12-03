# Tokyo Git

Two small buttons at the right end of the tab bar, Git and Review, that open lazygit or a branch review in a popup over the window for the repo you're in, in Tokyo Night Moon colors.

![Tokyo Git](preview.png)

## What you see

- **Buttons** (`tokyo-git` `{role: "buttons"}`, a 136px block): Git and Review, each a 14px icon and a 12px label in `muted`, 26px tall, radius 6, `hover` background on hover, right-aligned. Review is hidden until a review command is found.
- **Popup** for either tool: a dialog at 88% of the window, `frame: "none"`, background `popover` (solid `#1e2030`), 1px `border`, radius 12, large shadow. A 30px title bar: the tool's icon, “Git · repo · branch” (or “Review · …”) in 12px `foreground`, and on the right the keys that close it in small key boxes (`q` for lazygit, `esc` / `:qa` for review) followed by “close”. Below it, the program's terminal.
- **Repo chooser** when the focused terminal isn't in a git folder: a 460px dialog, same surface, a header “Not in a git folder. Open Git in:”, rows of space avatar (18px, Tokyo Night Moon color, dark letter), repo name in 13px and branch in 11px `dim`, the chosen row in `selected`, and a footer of key boxes (↑↓ move, ↵ open, esc close).

## How it behaves

- `cmd-g` / the Git button: lazygit in the focused terminal's repo, else in the space's folder's repo, else the chooser. Its config is the person's own lazygit config with `tokyonight_moon.yml` layered on top (`--use-config-file a,b`).
- `cmd-r` / the Review button: runs, in order of preference, `review_command` from `mods/tokyo-git/mod.json` settings (through `sh -c`), `tools/review/review.sh` in Herdr's home (installed by `extras/review/install.sh`), or `~/.config/tmux/scripts/review.sh`. With none, the button is hidden and the key says how to set one up.
- The program runs with `hc run --bg --rm --no-parent --label tokyo-git=1 --cwd <repo>`; the popup shows its terminal and closes when it exits. Closing the popup kills it. Before opening, programs labeled `tokyo-git=1` with no popup are killed.
- Only one popup at a time; pressing the key again while one is open does nothing.
- Review on another machine is refused with a note: the review setup lives on this computer.

## Built from

- One mod, `tokyo-git`, `place: "none"`, three roles by `props`: `buttons` (listens for `lazygit` and `review` from `nextCommand()`), `title` (the popup's title bar), `pick` (the chooser).
- Herdr functions: `focused`, `panes`, `spaces`, `terminals`, `agents`, `exec`, `hc` (`run`, `get`, `kill`, `ls`), `readTextFile`, `openOverlay`, `closeOverlay`, `notify`, `shared` (`space.colors`).
- Programs: `git`, `lazygit`; for review, Neovim with diffview, `fzf` and `gh` (see `extras/review`).
- Icons from the shipped `workspace-chrome` mod: `git-branch` for Git (Herdr's Changes button uses the `changes` icon) and `git-compare` for Review.

## Watch out

- The buttons have to be in the layout for `cmd-g` and `cmd-r` to work: a mod command reaches shown copies only.
- Write `mod.json` before `main.js` when creating the folder, or Herdr docks the mod by itself.
- The review's Neovim config lives in `~/.config/tokyo-review` (`NVIM_APPNAME=tokyo-review`); never write into the person's own Neovim config.
- Keep popups solid: any transparency lets the terminal behind show through.

## Done when

- The Git and Review buttons sit at the right end of the tab bar; Review only when a review command exists.
- `cmd-g` in a repo opens lazygit in Tokyo Night colors with “Git · repo · branch” in the title; `q` closes it and no lazygit terminal is left.
- Outside a git folder, `cmd-g` shows the chooser and enter opens the selected repo.
- After `extras/review/install.sh`, `cmd-r` opens Neovim with diffview and the `1 Branch diff  2 Uncommitted  3 Commits` bar.
