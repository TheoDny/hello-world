# hello-world

This template should help get you started developing with Vue 3 in Vite.

## Recommended IDE Setup

[VS Code](https://code.visualstudio.com/) + [Vue (Official)](https://marketplace.visualstudio.com/items?itemName=Vue.volar) (and disable Vetur).

## Recommended Browser Setup

- Chromium-based browsers (Chrome, Edge, Brave, etc.):
  - [Vue.js devtools](https://chromewebstore.google.com/detail/vuejs-devtools/nhdogjmejiglipccpnnnanhbledajbpd)
  - [Turn on Custom Object Formatter in Chrome DevTools](http://bit.ly/object-formatters)
- Firefox:
  - [Vue.js devtools](https://addons.mozilla.org/en-US/firefox/addon/vue-js-devtools/)
  - [Turn on Custom Object Formatter in Firefox DevTools](https://fxdx.dev/firefox-devtools-custom-object-formatters/)

## Type Support for `.vue` Imports in TS

TypeScript cannot handle type information for `.vue` imports by default, so we replace the `tsc` CLI with `vue-tsc` for type checking. In editors, we need [Volar](https://marketplace.visualstudio.com/items?itemName=Vue.volar) to make the TypeScript language service aware of `.vue` types.

## Customize configuration

See [Vite Configuration Reference](https://vite.dev/config/).

## Project Setup

```sh
bun install
cp .env.example .env
```

Copy `.env.example` to `.env` before starting the dev server so client env vars (for example `VITE_TEST_MESSAGE`) are loaded. Restart `bun dev` after changing `.env`.

## Environment variables

| Variable | Description |
| --- | --- |
| `VITE_TEST_MESSAGE` | Test string shown on the home page (`import.meta.env.VITE_TEST_MESSAGE`). |

Only variables prefixed with `VITE_` are exposed to the browser. See the [Vite env guide](https://vite.dev/guide/env-and-mode.html).

### Compile and Hot-Reload for Development

```sh
bun dev
```

### Type-Check, Compile and Minify for Production

```sh
bun run build
```

## Docker

The build stage uses **Bun 1.4+** so it can read `bun.lock` (`lockfileVersion: 2`).

`VITE_*` variables are baked into the static bundle at **build** time. Set them in `.env` (or your shell) before building the image.

```sh
cp .env.example .env
docker compose up --build
```

Open [http://localhost:8080](http://localhost:8080) (override the host port with `PORT=3000 docker compose up --build`).

Build the image without Compose:

```sh
docker build --build-arg VITE_TEST_MESSAGE="Hello from Docker" -t hello-world .
docker run --rm -p 8080:80 hello-world
```
