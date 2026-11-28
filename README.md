# Monk by the Sea: a T3 Code theme

A liquid-glass theme for [T3 Code](https://github.com/pingdotgg/t3code), built on One Dark Pro
colors with a blue accent. Caspar David Friedrich's *The Monk by the Sea* (1808–10, public
domain) fills the new-thread screen, and a blurred copy runs behind every thread.

What you get:

- **New-thread screen:** the painting, a large serif title that flashes in and shimmers, and
  glass pills for the project and permission controls.
- **Effort-reactive UI:** the input box, sidebar, header and side card wear a spinning light
  ring and a breathing glow that follow the model's reasoning level. The higher the effort,
  the faster and brighter it gets.
- **Inside threads:** the painting, lightly blurred, with a soft dark wash behind the text and aurora light in
  the effort color drifting behind the chat.
- **Glass layout:** a floating rounded sidebar, pill-shaped thread rows that lift on hover, a
  scanning light on running threads, and a glass header and dock.

| Effort | Ring and glow |
| --- | --- |
| Low / none | quiet silver ring |
| Medium | silver to white ring, soft white glow |
| High | blue to cyan ring, stronger blue glow |
| Extra High | violet to magenta ring, fast purple glow |
| Max / Ultra | spinning RGB ring, rainbow glow and text |

## Install

You need the T3 Code desktop app or web app on macOS or Linux, with `git` and `jq` installed.

**Easiest:** start a new thread in T3 Code with **Full access** turned on, and paste:

> Install the T3 Code theme from https://github.com/luke23571113/t3-theme. Clone it to
> ~/t3-theme (or pull if it's already there), read its README, then run ./install.sh.
> Tell me when it's done so I can reload with Cmd+R.

Then reload T3 Code (Cmd+R, or Ctrl+R on Linux). The theme comes in dark mode.

**By hand:**

```bash
git clone https://github.com/luke23571113/t3-theme.git ~/t3-theme
cd ~/t3-theme && ./install.sh
```

`install.sh` copies the theme and background image into `~/.t3/userdata/themes/`, then runs
`t3 theme set one-dark-pro-painting` to switch T3 Code to it. If the `t3` command isn't on
your `PATH`, pick **One Dark Pro + Painting** in **Settings → Appearance** instead.

## Update

Ask your agent to "pull ~/t3-theme and run ./install.sh again", or run:

```bash
cd ~/t3-theme && git pull && ./install.sh
```

## Uninstall

```bash
t3 theme set t3-code
rm ~/.t3/userdata/themes/one-dark-pro-painting.*
```

## Customize

Ask your agent to change anything: "make the sidebar glow subtler", "swap the background for
~/Pictures/wallpaper.jpg". The files it will edit:

| Path | What |
| --- | --- |
| `src/theme.json` | Name, appearance and color roles |
| `src/background.jpg` | Background image (JPEG, PNG or WebP up to 16 MB) |
| `src/css/00-base.css` | Registered properties and shared keyframes |
| `src/css/05-effort-vars.css` | Effort palette as `--odp-*` variables, read from the model button |
| `src/css/10-new-thread.css` | New-thread screen: painting, title, subtitle pill, context strip |
| `src/css/20-composer.css` | Input box everywhere: effort ring, placeholder sweep, Full access |
| `src/css/30-backdrop.css` | In-thread backdrop: lightly blurred painting, effort aurora, reading wash |
| `src/css/40-sidebar.css` | Floating glass sidebar, thread row pills, footer dock |
| `src/css/45-effort-frames.css` | Effort ring and breathing glow on the sidebar, header pill and details card |
| `src/css/50-header-panels.css` | Header title pill, right-side details card |
| `src/css/60-messages.css` | Message bubbles, reply headings and links, code blocks, scroll-to-end pill |
| `src/css/70-composer-plus.css` | Input box glass in threads, focus ring, send orb, effort spillover, picker colors |
| `src/css/80-overlays.css` | Glass menus, popovers, dialogs, tooltips; buttons, switches, scrollbars, settings |
| `src/css/99-motion.css` | Turns animations off when the system's Reduce Motion is on |

The CSS files are joined in filename order. `./install.sh --build` builds `dist/` without
installing. Each install writes to a temp file and renames it into place, so T3 Code never
reads a half-written theme.

## Notes for agents and tinkerers

- **Limits:** theme CSS can't run JavaScript, load files or add elements. See T3 Code's
  [appearance docs](https://github.com/pingdotgg/t3code/blob/main/docs/user/appearance.md).
- **Effort detection:** effects read the reasoning level from the model button's
  `aria-label` (e.g. "Opus 5.5, High"). This needs T3 Code in English.
- **Fragile selectors:** most rules use T3 Code's stable `data-*` hooks. These lean on
  markup that can change between releases:
  - the new-thread title (`[data-chat-composer-stack] > div … h1`)
  - the placeholder (`:has(> .composer-tiptap) ~ div` inside the input box)
  - the chat wrapper (`.bg-background:has([data-chat-column])`)
  - English `aria-label` text for the effort level and `Permissions: Full access`

  If an update breaks one, compare against the T3 Code source for your version. Written
  against T3 Code v0.1.13.
- **Performance:** the backdrop is blurred once and stays still. Glass panels use plain
  transparency over it, not live blur, and only the aurora and the rings move.
