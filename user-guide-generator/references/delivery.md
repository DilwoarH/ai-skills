# Delivery: per-app /docs or a central docs site

Ask the user to choose. Give one line on each and your recommendation for their repo.

| | Per-app `/docs` route | Central docs site |
|---|---|---|
| Where users find it | Inside the product, next to the screen they are on | One site, linked from every app |
| Look and feel | Matches the app (uses its layout and design system) | One docs theme for everything |
| Search | Per app | Across all apps |
| Ships with | The app's own deploy | A separate deploy |
| Best when | Apps have different users; help should feel part of the product | Same people use several apps; public help centre; many apps |
| Cost | A route and a Markdown pipeline in each app | One more thing to build and host |

Recommend **per-app** for one or two frontend apps with different audiences. Recommend **central** for three or more
apps, shared users, or when the team wants a public help centre.

For **central**, recommend a folder in this repo (`docs-site/`) over a separate repo: docs and code then change in
the same pull request, and the CI check works without cross-repo set-up. Use a separate repo only if the user wants
it (for example, a content team owns the docs). If so, the rules ask for a linked docs PR, and the CI check cannot
enforce it.

## Shared rules for both

- Content is Markdown or MDX, in the repo, next to the code it describes.
- Front matter on every page:

  ```yaml
  ---
  title: Export a report
  description: Export any report as a CSV file.
  type: how-to          # tutorial | how-to | reference | explanation | troubleshooting
  audience: editors     # optional: roles that can do this
  last_reviewed: 2026-12-08
  commit: a1b2c3d
  ---
  ```

- Navigation order comes from the information architecture, not from file names. Use the generator's sidebar config
  or a `_meta`/`index` file.
- Docs pages must be reachable without signing in, unless the app is private and the user agrees.
- Images live next to the page that uses them.

## Per-app `/docs` recipes

Check the framework version in the repo and the framework's current docs before you write code. These are the usual
approaches; pick the one that adds the fewest new dependencies.

| Framework | Content folder | Route | Notes |
|---|---|---|---|
| Next.js (App Router) | `content/docs/` | `app/docs/[[...slug]]/page.tsx` | Use `@next/mdx` or an MDX loader the app already has. Fumadocs is a good fit if the user wants a full docs UI inside a Next.js app. Generate static params for all pages. |
| Next.js (Pages Router) | `content/docs/` | `pages/docs/[[...slug]].tsx` | `getStaticPaths` / `getStaticProps` over the content folder. |
| Nuxt | `content/docs/` | `pages/docs/[...slug].vue` | Nuxt Content module. |
| SvelteKit | `src/lib/docs/` or `content/docs/` | `src/routes/docs/[...slug]/` | mdsvex, or load Markdown in `+page.ts`. Prerender. |
| Remix / React Router 7 | `app/docs/` | `docs.$.tsx` / `docs/*` | MDX via the bundler plugin. |
| Astro | `src/content/docs/` | `src/pages/docs/[...slug].astro` | Content collections. Starlight if the whole site is docs. |
| Vite + React SPA | `src/docs/` | Router route `/docs/*` | `@mdx-js/rollup`, `import.meta.glob` for the page list. |
| Vite + Vue SPA | `src/docs/` | Router route `/docs/:slug*` | `unplugin-vue-markdown` or similar. |
| Angular | `src/assets/docs/` | Lazy `docs` route | `ngx-markdown`. |
| Rails | `app/views/docs/` or `docs/` | `get "docs(/*slug)"` | Render Markdown with `commonmarker` or `redcarpet`. Whitelist slugs. |
| Django | `templates/docs/` or `docs/` | `path("docs/<path:slug>", ...)` | `markdown` package. Whitelist slugs. |
| Laravel | `resources/docs/` | `Route::get('/docs/{slug?}', ...)` | `Str::markdown` (league/commonmark). Whitelist slugs. |

Rules:

- Reuse the app's layout, header and design-system components (typography, links, callouts). Docs must look like part
  of the product.
- Add a docs sidebar (from the IA) and a page table of contents for long pages.
- **Security:** if the route reads files by slug, map slugs to a known list of pages. Never build a file path from
  user input. Do not render raw HTML from Markdown unless the content is trusted and the renderer sanitises it.
- Add a **Help** link in the app's main navigation, user menu or footer, pointing to `/docs`.
- Add the docs pages to the sitemap if the app is public.

## Central docs site recipes

| Generator | Good for | Multi-app pattern |
|---|---|---|
| Starlight (Astro) | JS/TS teams; fast, accessible defaults, built-in search (Pagefind) | One sidebar group per app |
| Docusaurus | React teams; versioning; large sites | Multi-instance docs plugin: one instance per app, each with its own route and sidebar |
| MkDocs Material | Python teams; non-developers editing Markdown | Top-level nav section per app; `mkdocs-monorepo-plugin` if each app keeps its own docs folder |
| VitePress | Vue teams; small and fast | Sidebar per path prefix |
| GOV.UK tech-docs-template | UK government teams who want GOV.UK look | One section per app. Aimed at technical docs; for public user help, GOV.UK guidance pages are often the better home. |

Rules:

- Put it in `docs-site/` with its own `package.json` (or equivalent) and build script.
- Either keep each app's pages in the app (`apps/web/docs/`) and have the site read them, or keep all pages in
  `docs-site/content/<app>/`. Prefer pages in the app folder: then a change to the app and its docs sit together, and
  the CI check is simpler. Use the generator's multi-folder support or a small copy step at build time.
- Landing page: one card per app, with who it is for.
- Shared glossary if apps share terms.
- Add a **Help** link from each app to its section.
- Deploy: use whatever the repo already deploys with (Vercel, Netlify, GitHub Pages, Cloudflare Pages, S3). Ask
  before you add a new hosting service.
