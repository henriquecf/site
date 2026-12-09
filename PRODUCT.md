# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

hencf.org is Henrique Cardoso de Faria's public home base, and it serves several audiences equally, with no single primary one:

- Engineers who arrive through a blog post about agentic engineering, Ruby/Rails or infrastructure, often from LinkedIn or X, and decide whether his work is worth following.
- Hiring managers and recruiters judging whether he is the agentic engineer they need, usually after seeing his name on an application or a post.
- Prospective consulting clients of HC Digital Services LLC looking for AI or Rails help.
- The Ruby community in Portugal and beyond (Euruko 2025, open source).

## Product Purpose

Show, through the writing and the work, how one principal engineer builds production software by directing AI agents: the loops, guardrails, reviews and benchmarks around them. The blog is the core. A good visit ends with the visitor having read a post in depth. Contact, the resume and the chat agent are secondary paths.

## Positioning

The writing comes from someone running agents in production at a real company (BSPK, a clienteling platform for luxury retail brands) and on his own products, and it is honest about what failed. It is not commentary from the sidelines. The site itself is built and operated the same way.

## Operating Context

- Posts are Markdown (Redcarpet + Rouge), long-form (~800–1,300 words), weekly since early 2026, published from files or through the publishing API. Each has social copy for LinkedIn and X that links back to it.
- Posts are shared on LinkedIn and X, so a visitor can land on a post without ever seeing the home page.
- `/resume` doubles as the printable CV: Cmd+P → Save as PDF must stay clean. It is attached to job applications.
- `/chat` is an AI agent (RubyLLM + Claude Haiku) that answers questions about his work from the posts and site content.
- `/uses` lists his tools; `llms.txt` serves the site to AI agents.

## Capabilities and Constraints

- Rails 8.1, Importmap only (no Node), Hotwire, one hand-written CSS file, Propshaft. No Tailwind or preprocessors.
- Server-side, cookie-free analytics (Ahoy). No third-party trackers.
- All profile and resume facts come from `config/profile.yml`, the single source for the homepage and `/resume`.
- Content rules (AGENTS.md): never name BSPK's customer brands; posts about holes or wrong data in BSPK's product don't name BSPK.
- Job search: subtle only. The existing "open to new conversations" line in the consulting entry is the limit; no louder "open to work" signals.

## Brand Commitments

- Name: Henrique Cardoso de Faria. Short mark `<hf/>`. Title "Principal Engineer · Agent Systems"; "agentic engineering" names the practice.
- Voice: first person, conversational and direct, no fluff, honest about what works and what doesn't; concrete examples over abstract claims.
- Photo: GitHub avatar (https://github.com/henriquecf.png).

## Evidence on Hand

- Published posts in `db/posts/` and through the API, plus custom OG images.
- Real projects: Espirita.club, Guia Espírita, Digitalmente, hencf.org, redis-pub-sub, the agent kits.
- Euruko 2025 local organizer; open-source contributions.
- No testimonials, client logos or metrics beyond what `config/profile.yml` states. Don't invent any.

## Product Principles

1. The writing is the product. Every surface should get a reader into a post or deeper into one.
2. Show the work, don't sell it: concrete systems and honest outcomes over claims.
3. One source of truth: profile facts live in `config/profile.yml`, and posts are the record.
4. Fast and light: server-rendered, no build step, no trackers, readable without JavaScript.
5. Readable everywhere it's used: on a phone from a social link, on a desktop, and printed as a resume.

## Accessibility & Inclusion

No product-specific standard has been set beyond good practice (WCAG 2.2 AA as the working target). Posts include code blocks, so contrast and font size in code matter.
