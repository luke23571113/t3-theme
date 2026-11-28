# T3 Code theme: One Dark Pro + Painting

A custom [T3 Code](https://github.com/pingdotgg/t3code) environment theme: One Dark Pro colors
with a blue accent, a painting behind the new-thread screen (Caspar David Friedrich's
*The Monk by the Sea*, public domain), liquid-glass controls, and a light ring around
the composer that changes with the reasoning level.

## Install / update

```bash
./install.sh
```

The script builds `dist/` from `src/`, copies the theme JSON and background image into
`~/.t3/userdata/themes/` (temp file + rename), and runs `t3 theme set one-dark-pro-painting`.
Use `./install.sh --build` to build without publishing. It needs `jq`.

## Layout

| Path | What |
| --- | --- |
| `src/theme.json` | Name, appearance and color roles |
| `src/css/00-base.css` | Registered properties and shared keyframes |
| `src/css/05-effort-vars.css` | Effort palette as `--odp-*` variables, read from the model button |
| `src/css/10-new-thread.css` | New-thread screen: painting, title, subtitle pill, context strip |
| `src/css/20-composer.css` | Composer everywhere: placeholder sweep, effort light ring, Full access |
| `src/css/30-backdrop.css` | In-thread backdrop: blurred painting, effort aurora, pixel grid |
| `src/css/40-sidebar.css` | Floating glass sidebar, thread row pills, footer dock |
| `src/css/45-effort-frames.css` | Effort ring + breathing glow on the sidebar, header pill and details card |
| `src/css/50-header-panels.css` | Header title pill, right-side details card |
| `src/css/99-motion.css` | Turns animations off under macOS Reduce Motion |
| `src/background.jpg` | Background image |

CSS files are joined in filename order.

## Composer light ring

Picked from the model button's `aria-label`, which ends with the reasoning level:

| Level | Ring |
| --- | --- |
| Low / none | one faint white light |
| Medium | one white light |
| High | three blue lights |
| Extra High | five purple lights |
| Max / Ultra / Ultrathink | spinning RGB strip with a color-cycling glow |

## Fragile selectors

The guide's stable hooks are `data-slot`, `data-workspace-area` and the other `data-*`
attributes. Some rules also lean on markup that can change between T3 Code releases:

- the new-thread title (`[data-chat-composer-stack] > div … h1`)
- the placeholder (`[contenteditable] ~ div` inside the composer)
- English `aria-label` text for effort level and `Permissions: Full access`

If an update breaks one of these, check the T3 Code source for the release you're on.
Written against T3 Code v0.1.13.
