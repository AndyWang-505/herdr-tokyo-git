# Tokyo Git

Git and branch review popups for [Herdr](https://herdr.dev), in Tokyo Night Moon colors: `cmd-g` opens lazygit and `cmd-r` opens a review of everything the branch changed, each over the window, for the repo you're in. Made for the [Tokyo Night Glass](https://github.com/AndyWang505/herdr-tokyo-flow) layout, and works in any layout.

![Tokyo Git](preview.png)

**Needs:** `git`, and `lazygit` for `cmd-g`. The optional branch review needs Neovim 0.10 or later.

## What it does

- **Git and Review buttons**, and the keys `cmd-g` and `cmd-r`.
- **lazygit (`cmd-g`)** in a popup titled with the repo and branch, in a Tokyo Night Moon theme layered over your own lazygit config. `q` closes it.
- **Branch review (`cmd-r`)**, optional; see below. Without it the Review button stays hidden.
- **Picks the repo**: the focused terminal's repo; outside a git folder, a list of the repos your spaces work in (↑↓, enter, esc).
- Programs left behind by a closed popup are cleaned up the next time one opens.

## Install

Ask the agent in Herdr: “add https://github.com/AndyWang505/herdr-tokyo-git”. It copies `mods/tokyo-git`, merges `keys.json` and adds the buttons to your layout.

Or by hand:

1. Copy the mod:

   ```sh
   git clone https://github.com/AndyWang505/herdr-tokyo-git
   cp -R herdr-tokyo-git/mods/tokyo-git ~/.config/herdr-app/mods/
   ```

2. Add these to the `"global"` section of `~/.config/herdr-app/keys.json`:

   ```json
   "cmd-g": "tokyo-git.lazygit",
   "cmd-r": "tokyo-git.review"
   ```

3. Add the buttons to your layout, `~/.config/herdr-app/layouts/<your layout>.json`. In Tokyo Night Glass, add this to the `children` of the `tab-bar` row, after `tabs`; in another layout, at the right end of its tab bar or in any top row. Herdr applies it when you save:

   ```json
   { "id": "tokyo-git-buttons", "type": "block", "size": { "px": 136 }, "window_drag": true,
     "content": { "mod": "tokyo-git", "props": { "role": "buttons" } } }
   ```

   `cmd-g` and `cmd-r` only work while the buttons are in the layout.

## Branch review (`cmd-r`)

`cmd-r` opens what the current branch changed since it forked from its base, in Neovim with [diffview](https://github.com/sindrets/diffview.nvim): `1` the branch diff, `2` the uncommitted changes, `3` the branch's commits. Files open read-only; `<space>ge` allows editing. When other worktrees of the repo have changes, a list asks which one to review, and quitting Neovim returns to it.

It's optional. To install it, from the cloned repo:

```sh
extras/review/install.sh
```

It needs `git` and Neovim 0.10 or later, and uses `fzf` (the worktree list) and `gh` (the PR's base branch) when they are there. Neovim runs with its own config in `~/.config/tokyo-review` (`NVIM_APPNAME=tokyo-review`), so your own Neovim setup isn't touched. Run the script again to update.

To use another tool instead, set `review_command` in `~/.config/herdr-app/mods/tokyo-git/mod.json`; it runs in the repo's folder:

```json
"settings": { "review_command": "nvim -c DiffviewOpen" }
```

`git difftool -d`, `tig` or `lazygit log` work too.

## Credits

See [NOTICE](NOTICE). Licensed under the [Apache License 2.0](LICENSE).
