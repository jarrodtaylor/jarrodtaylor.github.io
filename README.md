# Site

A small Elixir static-site generator and preview server. Markdown and assets
live in `priv/published/`; generated HTML, bundled assets, and the sitemap are
written to `docs/`.

## Requirements

- Elixir and Erlang/OTP versions compatible with the project (`mix.exs` requires
  Elixir `~> 1.20`)
- The project’s Mix dependencies

Install dependencies with:

```sh
mix deps.get
```

## Build the site

Build the generated site without starting the server or file watcher:

```sh
mix run --no-start -e 'Site.run(:all)'
```

This bundles the assets with esbuild, renders Markdown files, and creates or
updates `docs/sitemap.xml`. The generated output goes in `docs/`.

## Preview and watch for changes

Start the local Bandit server and development watcher:

```sh
mix run --no-halt
```

The application builds the site on startup, serves the generated files at
<http://localhost:4000>, and watches the configured source and output
directories. Changes to Markdown trigger a content rebuild; changes to CSS or
JavaScript trigger an asset build. The sitemap is refreshed when generated HTML
changes.

Stop the server with `Ctrl+C`.

## Content and assets

- Add published content as `.md` files under `priv/published/`. Its path is
  preserved in `docs/`, with the extension changed to `.html` (for example,
  `priv/published/about.md` becomes `docs/about.html`).
- Markdown files whose basename starts with `_` are ignored by the site build.
  They can be used as layout or include templates.
- A YAML front matter block is optional. Use the `layout` key to render the
  Markdown body inside another template; the body is passed to that template as
  `inner_content`. Other front matter values are available to the renderer as
  assigns.

  ```markdown
  ---
  title: About
  layout: _layout.md
  ---

  Page content goes here.
  ```

  Layout paths are resolved relative to `priv/published/`.

- Place the esbuild entry points in `priv/published/@/`: `async.js`, `defer.js`,
  and `styles.css`. They are bundled into `docs/@/` using the `default` esbuild
  profile in `config/config.exs`.
- `priv/drafts/` is not part of the configured build input; only
  `priv/published/` is built and watched.

## How it is organized

- `Site.Application` starts the Bandit server and `Site.Watcher`.
- `Site` coordinates the asset, Markdown, and sitemap build steps, and provides
  template helpers.
- `Site.Markdown` parses front matter, renders Markdown, and writes changed HTML
  files.
- `Site.Sitemap` generates `docs/sitemap.xml` from generated HTML pages
  (excluding `404.html`).
- `Site.Server` serves `docs/`, resolves extensionless HTML routes, and serves
  `docs/404.html` for HTML requests that do not match a page.
- `Site.Watcher` rebuilds the relevant output as source files change.

The source and output directories, along with the site domain used in the
sitemap, are configured in `config/config.exs`.
