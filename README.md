# HeroicDirect

Launch [Heroic Games Launcher](https://heroicgameslauncher.com/) games directly
from your application menu — no need to open the Heroic GUI first.

HeroicDirect discovers every game you have installed via Heroic (GOG,
Epic/Legendary, Amazon/Nile, sideloaded), and either launches them on demand
via the registered `heroic://` URI scheme or generates `.desktop` entries so
they appear in your start menu / app launcher.

## Why?

The Heroic CLI (`heroic launch <id>`) is unreliable when Heroic is already
running — the second invocation prints `Heroic is already running, quitting
this instance` and exits without launching anything. The `heroic://` URI
handler routes correctly to the running instance (or starts one if needed),
making it the right primitive for "click once, play".

## Requirements

- Linux with `xdg-utils` installed (`xdg-open`, `update-desktop-database`)
- Heroic Games Launcher with at least one installed game
- Python 3.9+
- Optional, for nice icons: `imagemagick` (`magick`/`convert`) or `icoutils`
  (`icotool`) to convert GOG `.ico` files to PNG

## Install

```sh
git clone https://github.com/Innomen/HeroicDirect.git
cd HeroicDirect
./install.sh
```

`install.sh` symlinks `heroicdirect` into `~/.local/bin/`. Make sure that
directory is on your `PATH`.

## Usage

```sh
# List every installed Heroic game with its runner and app id
heroicdirect list

# Launch a game (matches by id or any unique title fragment)
heroicdirect launch "Bleak Faith"
heroicdirect launch 2135168204

# Generate a .desktop entry so the game appears in your app menu
heroicdirect shortcut "Bleak Faith"

# Generate shortcuts for everything you have installed
heroicdirect shortcut-all

# Tear down
heroicdirect remove                   # all HeroicDirect shortcuts
heroicdirect remove bleak             # only those whose slug contains "bleak"
```

Shortcuts are written to `~/.local/share/applications/heroicdirect-<slug>.desktop`
and tagged with `X-HeroicDirect-*` keys so they are easy to identify and
clean up.

## How it works

For each runner, HeroicDirect reads the same on-disk config that Heroic itself
maintains:

| Runner               | Source                                                         |
| -------------------- | -------------------------------------------------------------- |
| GOG                  | `~/.config/heroic/gog_store/installed.json`                    |
| Epic (Legendary)     | `~/.config/heroic/legendaryConfig/legendary/installed.json`    |
| Amazon (Nile)        | `~/.config/heroic/nile_config/installed.json`                  |
| Sideloaded           | `~/.config/heroic/sideload_apps/library.json`                  |

Titles are taken from the matching `store_cache/*_library.json`. Launching
invokes:

```sh
xdg-open heroic://launch/<runner>/<app_name>
```

…which is dispatched to Heroic via its registered protocol handler.

## License

MIT — see `LICENSE`.
