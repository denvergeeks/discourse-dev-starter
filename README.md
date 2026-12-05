# Dev Starter

A Discourse theme component for local theme development. It adds a single
header button, and it is meant as a small, working starting point for trying
out the theme-component workflow.

## Header button

The component adds a rocket icon button to the site header.

- **Placement:** before the search icon in the header icon area. On pages where
  core hides the header search icon (for example, a homepage with the welcome
  banner search), it appears just to the left of the next icon, such as chat.
- **Tooltip:** hovering the button shows "Dev Starter".
- **Click:** clicking shows a short success toast that says "Hello from the Dev
  Starter theme component!"

It is built only from public, upgrade-safe APIs:

- `api.headerIcons.add("dev-starter", DevStarterHeaderButton, { before: "search" })`
  registers the button in the header.
- `DButton` from `discourse/ui-kit/d-button` renders it as a flat icon button
  (`btn-flat icon`) that matches the other header icons.
- The `toasts` service shows the message.

## Files

| File | Purpose |
| --- | --- |
| `javascripts/discourse/api-initializers/dev-starter.gjs` | The `DevStarterHeaderButton` component and its header registration |
| `locales/en.yml` | Button text, under `header_button.title` (tooltip) and `header_button.toast` (message) |

## Customizing

- **Change the text:** edit `header_button.title` or `header_button.toast` in
  `locales/en.yml`.
- **Change the icon:** change `@icon="rocket"` to any icon in Discourse's SVG
  icon set. Icons outside the core set must also be added to the
  `svg_icon_subset` site setting.
- **Change the position:** pass a different `before` or `after` header icon
  key, such as `"chat"`, `"hamburger"` or `"user-menu"`.
- **Change the behavior:** replace the body of `sayHello()`.
- **Style it:** target `.dev-starter-header-button` (the `<li>`) or
  `.dev-starter-header-button__btn` (the button) in `common/common.scss`.

## Local development

Requires a local Discourse development site and the
[`discourse_theme`](https://github.com/discourse/discourse_theme) CLI.

```sh
cd ~/discourse-themes/dev-starter
pnpm install
discourse_theme watch .   # uploads changes to http://localhost:3000 as you save
pnpm lint                 # ESLint, Prettier, Stylelint and type checks
```

The component must be added to an active theme (for example, Foundation) under
**Admin → Appearance → Themes and components** for the button to show.
