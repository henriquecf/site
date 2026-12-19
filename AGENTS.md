# AGENTS.md

This file provides guidance to Codex (Codex.ai/code) when working with code in this repository.

## Project Overview

Rails 8.1.4 application ("Site") running Ruby 4.0 (latest patch) on SQLite3. Uses the Solid suite (Solid Cache, Solid Queue, Solid Cable) backed by SQLite for cache, background jobs, and Action Cable. Deployed via Kamal with Docker containers using Thruster as the HTTP proxy in front of Puma.

## Common Commands

### Development

```bash
bin/setup              # Initial setup (bundle, db:prepare, starts dev server)
bin/setup --reset      # Reset setup (drops DB first)
bin/setup --skip-server # Setup without starting server
bin/dev                # Start development server (Puma on port 3000)
```

### Testing

```bash
bin/rails test                        # Run unit + integration tests
bin/rails test test/models/user_test.rb  # Run a single test file
bin/rails test test/models/user_test.rb:42  # Run a single test at line
bin/rails test:system                 # Run system tests (Capybara/Selenium)
```

Tests run in parallel using all available processors. Fixtures are loaded automatically.

### Linting & Security

```bash
bin/rubocop            # RuboCop check (rubocop-rails-omakase style)
bin/rubocop -a         # Auto-correct
bin/brakeman --quiet --no-pager  # Static security analysis
bin/bundler-audit      # Gem CVE audit
bin/importmap audit    # JS importmap vulnerability audit
```

### Full CI Suite (locally)

```bash
bin/ci                 # Runs: setup, rubocop, bundler-audit, importmap audit, brakeman, tests, seed test
```

### Database

```bash
bin/rails db:prepare   # Create + migrate (idempotent)
bin/rails db:migrate   # Run pending migrations
bin/rails db:seed      # Seed data
```

## Architecture

- **Frontend:** Propshaft asset pipeline, Import Maps (no Node.js), Turbo + Stimulus (Hotwire)
- **Backend:** Standard Rails MVC with `ApplicationController` enforcing `allow_browser versions: :modern`
- **Profile/Resume:** Structured personal data lives in `config/profile.yml` (identity, summary, experience, skills, projects, community, education, languages). Loaded by `app/models/profile.rb`. Homepage Projects section reads `Profile.projects`; `/resume` (PagesController#resume → `app/views/pages/resume.html.erb`) renders the full CV. Print stylesheet (`@media print` in `application.css`) makes Cmd+P → Save as PDF produce a clean PDF — no PDF gem needed. Update the YAML to update both the homepage and the resume.
- **Blog:** Post model with Markdown body, rendered via Redcarpet + Rouge. Routes: `/blog` (index), `/blog/:slug` (show). Each post has optional `linkedin_body` and `x_body` fields for social media posts, viewable at `/blog/:slug/share` (unlisted). `x_body` stores a single tweet. Posts are stored as YAML+Markdown files in `db/posts/` (`<slug>.yml` for metadata, `<slug>.md` for body). The `posts:load` rake task creates or updates posts on deploy (runs in `bin/docker-entrypoint` after `db:prepare`). To add a new post: create the `.yml` and `.md` files, commit, and deploy, or use the publishing API (below).
- **Publishing API:** `/api/v1` (`app/controllers/api/v1/`, on `ActionController::API`, so no `allow_browser` and no Ahoy). `GET/POST /posts`, `GET/PATCH /posts/:slug`, `POST /uploads`. Bearer token from `ENV["POSTS_API_TOKEN"]`, falling back to `credentials.posts_api_token`; with neither set, every API route 404s. `published_at` null = draft, future = scheduled; send ISO 8601 with an offset (a time without one is read as UTC), and an unparseable time is a 422, never a silent unpublish. There's no DELETE: unpublish by setting `published_at` to null. Slugs are permanent: `PATCH` refuses a new slug, since a renamed file post would come back on the next deploy. Active Storage's own write routes (direct uploads, disk PUTs) are blocked in `config/initializers/rack_attack.rb`; images only come in through `/uploads`. Drafts come with a `preview_url` (`/blog/preview/:token`: signed, expires after 30 days, noindex, not tracked). Uploads take PNG/JPEG/WebP/GIF up to 5 MB, as multipart `file` or JSON `{filename, data}` with base64 data. The type is read from the bytes, and files are stored with Active Storage on the `storage/` volume. **Source rule:** creating or updating a post through the API sets `posts.source` to `"api"`, and `posts:load` then skips it, so deploys never clobber it. Edit those posts through the API, not the files. `SITE_URL=https://hencf.org POSTS_API_TOKEN=… bin/rails posts:pull` writes API posts back to `db/posts/` (with `source: api`) as a git backup, and on a fresh database `posts:load` recreates them as API posts.

  ```bash
  curl -H "Authorization: Bearer $POSTS_API_TOKEN" -F file=@diagram.png https://hencf.org/api/v1/uploads
  # => {"url":"https://hencf.org/rails/active_storage/blobs/proxy/…/diagram.png","markdown":"![diagram](https://…)",…}
  curl -H "Authorization: Bearer $POSTS_API_TOKEN" -H "Content-Type: application/json" https://hencf.org/api/v1/posts \
    -d '{"title":"My post","body":"Intro.\n\n![diagram](https://hencf.org/rails/active_storage/blobs/proxy/…/diagram.png)"}'
  # => {"slug":"my-post","status":"draft","preview_url":"https://hencf.org/blog/preview/…",…}
  ```
- **Database:** SQLite3 for all environments. Production uses separate SQLite files for primary data, cache, queue, and cable (all in `storage/`)
- **Jobs:** Solid Queue running inside Puma (`SOLID_QUEUE_IN_PUMA=true`) in async mode (`solid_queue_mode :async` in `config/puma.rb`): the supervisor, dispatcher, worker and scheduler are threads in the Puma process rather than four forks, to save roughly 300 MB on the 2.4 GB server. Web and job threads share each database pool, so every production database gets `max_connections` of `RAILS_MAX_THREADS` + 7 (10 by default); `processes:` in `config/queue.yml` and `JOB_CONCURRENCY` are ignored in this mode. Jobs share the GVL with requests, so CPU-heavy jobs (sitemap generation) slow responses while they run. On shutdown, a job still running after `SolidQueue.shutdown_timeout` (5s) is cut off and its claim released, as in fork mode.
- **Analytics:** Ahoy (`ahoy_matey`) for server-side, cookie-free page view tracking. Data stored in SQLite (`ahoy_visits` + `ahoy_events` tables). Tracked via `after_action` in `ApplicationController`. Rake tasks: `analytics:dashboard`, `analytics:daily`, `analytics:referrers`, `analytics:devices`, `analytics:hourly`, `analytics:all`. Run from production via `kamal app exec "bin/rails analytics:dashboard"`.
- **Deployment:** Kamal + Docker, Thruster proxy, jemalloc allocator, non-root container user. Server IP stored in Rails credentials (not hardcoded in deploy.yml).
- **SEO:** OG + Twitter Card meta tags (via `content_for` in layout), JSON-LD structured data (Person, ProfessionalService, BlogPosting). JSON-LD with any text from a post goes through `json_ld_tag` (`StructuredDataHelper`, a hash serialized by `to_json`), never written by hand in ERB: `j`'s `\'` is not JSON, and a search engine drops the whole block over one apostrophe. The meta description is cut for search (`search_description`, `MetaTagsHelper`: up to the last sentence that fits in 160 characters, else at a word); og and twitter keep the whole text. Every page has one address: `www.hencf.org` 301s to `hencf.org` (308 for POST and the other methods, `config/routes.rb`; `www` stays in `deploy.yml`'s proxy hosts so the redirect is reached), and the canonical and og:url leave out the query but for `/blog`'s `?page=` (`canonical_page_url`).
- **AI Chat:** RubyLLM 2.x + Claude Haiku 5.5 (`claude-haiku-5-5`, Anthropic provider) at `/chat`. Session-scoped conversations, Turbo Streams broadcasting via `broadcasts_to`, 3 agent tools (search blog posts, get blog post, search site content). System prompt built from `app/content/llms_base.txt`. `ChatResponseJob.configure(chat)` is the one place the agent is set up (model, prompt, tools, `with_thinking(effort: :low, display: :summarized)`); the recorded tests in `test/agent/chat_agent_test.rb` go through it too. Low effort was picked over medium after a side-by-side run: same answers, about half the wait, and sometimes no reasoning at all, so the UI hides an empty reasoning panel. The reasoning summary streams into `message_<id>_thinking_text` and the answer into `message_<id>_content`; assistant turns replay to Claude with their signed thinking (RubyLLM reads `thinking_text`, `thinking_signature` and `raw_reasoning`), which Claude requires on tool-use turns, so never strip those fields. Each tool call shows as a line under the reply (`MessagesHelper#tool_call_label`). A failed run broadcasts `messages/_error` and reports to `Rails.error`; the 21st message in an hour gets `messages/_rate_limited` (429). Rate limited: 20 messages/hour per session (`MessagesController::HOURLY_LIMIT`); Rack::Attack's chat throttle sits above it at 30 as a backstop, since at the same limit its bare "Retry later" would answer first. Cleanup job deletes chats older than 30 days. ActionCable with `async` adapter in development, Solid Cable in production. The key is `anthropic_api_key` in Rails credentials (or `ANTHROPIC_API_KEY`); VCR scrubs it and the organization and workspace ids from cassettes. Chats are created with `model: ChatResponseJob::MODEL, provider: :anthropic`, and `with_model` moves older Groq-era chats over. The model must be in the `ruby_llm_models` registry: a new model id needs a data migration that reloads it (see `20261209190000_reload_ruby_llm_model_registry.rb`), and a running server keeps the registry it booted with. `Message#to_partial_path` is pinned to `messages/message`, since RubyLLM 2 otherwise picks a partial per role. RubyLLM owns the `ruby_llm_models`, `ruby_llm_tool_calls` and `ruby_llm_usages` tables; the app has no `Model`/`ToolCall` classes. RubyLLM 2.2 lets one run work a chat at a time (the `claim_token`/`claimed_until` columns): a message sent while a reply is still streaming is queued in `ruby_llm_queued_messages` and picked up by the running job, and a run cut off by a deploy holds its claim for about a minute. `DELETE /chat` clears the session's chats and redirects to a fresh conversation. Suggestions and "New chat" button visibility controlled by `@new_chat` (set before `messages.build` to avoid association pollution).

## CI (GitHub Actions)

Five parallel jobs on PRs and pushes to `main`: `scan_ruby` (brakeman + bundler-audit), `scan_js` (importmap audit), `lint` (rubocop), `test` (unit/integration), `system-test` (capybara with screenshot upload on failure).

There is no `gh signoff` gate (the step is commented out in `config/ci.rb`) and no deploy workflow.

## Deployment

**Deploys are manual — nothing deploys on push or merge.** Flow: commit straight to `main`, push (cloud CI runs on its own), then `bin/kamal deploy`.

Kamal + Docker with Thruster in front of Puma; jemalloc allocator, non-root container user. Serves `hencf.org` and `www.hencf.org`. Unlike the other apps on the espirita.club box, this one terminates its origin TLS itself via kamal-proxy (`proxy.ssl: true`) rather than sitting behind a shared Caddy — so there's no accessory to reboot after edge changes. The server IP comes from Rails credentials (`rails credentials:fetch server_ip`) rather than being hardcoded in `deploy.yml`. DNS for both hosts is on Cloudflare with the proxy on, so visitors reach kamal-proxy through Cloudflare. A Cloudflare 52x error (522 is a connection timeout) means Cloudflare couldn't reach the server: check `bin/kamal proxy logs` and a direct request (`curl --resolve hencf.org:443:<server_ip> https://hencf.org/up`) before suspecting the app.

Blog posts are loaded on deploy: `bin/docker-entrypoint` runs `posts:load` after `db:prepare`, so adding a file post means committing the `.yml`/`.md` pair and deploying. Posts sent through the publishing API go live without a deploy.

## Content rules

- **Never name BSPK customer brands.** Use neutral phrasing like "top-tier luxury retail brands" or "BSPK's customers" instead. This applies to homepage, blog posts, resume, `app/content/llms_base.txt`, social copy, and VCR cassettes in `test/cassettes/agent/` (which record the chat agent's system prompt body — must stay in sync). For example tenant subdomains in posts, use placeholder hostnames like `acme.bspk.com`. Don't invent names either.
- **Social copy (LinkedIn + X) is personal, not nerdy.** The `linkedin_body` and `x_body` for a post lead with the human feeling or situation (the dread of a near-full server, the embarrassing wrong guess, the irony), not the technical mechanics or a list of what was done. Keep jargon out of the social copy; the detail is what the linked post is for. Open on the emotion or story, lean into self-deprecation and surprise, then drop the link softly.
- **Posts are high level and lead with the why.** Open with why the work was done and why it mattered to the author (the people it's for, the place, the community), then what it changed for the product and its users. The process (what the agents produced, what got dropped) gets a sentence, not a changelog. Technical detail only where it carries the point: no code snippets or vulnerability tables unless the post is about them. Aim for about 800–1,300 words. The reference is `db/posts/admin-pages-lost-to-an-ai-agent.md`.
- **Posts about holes or wrong data in BSPK's product don't name BSPK**, in the post, its description or its social copy. Say "the platform I work on" or "the company I work for" (and "our customers", `acme.example.com`, instead of the BSPK-named phrasing in the rule above), keep domain words generic, and leave out defence settings, fixes that aren't finished, and counts of fixes.

## Code Style

Uses `rubocop-rails-omakase` (Rails default opinionated style). Run `bin/rubocop` before committing.

## Pre-commit Checklist

Always run `bin/ci` locally before committing to catch lint, security, and test failures early.
