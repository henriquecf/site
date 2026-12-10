---
version: 1
slug: "app-views-posts-show-html-erb"
primary_target: "app/views/posts/show.html.erb"
related_targets: ["app/views/layouts/application.html.erb","app/views/posts/index.html.erb","app/views/pages/home.html.erb","app/views/pages/resume.html.erb","app/views/pages/uses.html.erb","app/views/chats/show.html.erb"]
---

# Surface brief: hencf.org (site-wide redesign, post page first)

Scope: every public page (post, blog index, home, resume, uses, chat). Visitor mode: Read. The post page is the primary surface; the others share its frame.

Audience and job: engineers, hiring managers, clients and the Ruby community, mostly landing on a post from a social link. The job is to read a post in depth; contact, resume and chat are secondary paths. Constraints: one hand-written CSS file, Importmap only, self-hosted fonts, the resume must still print cleanly, readable without JavaScript.

## Direction contract

THESIS: The frame is black velvet with Viana gold, and the Viana heart is a circuit: the heart of code (EuRuKo 2025, Viana's own Ruby conference), its filigree rewritten as gold traces. The reading column stays plain white. It refuses the category default (a centred grey blog column, thin sticky nav, card grid), jeweller's-window luxury (no chains, beads, curls, gold gradients, glows or glass) and the circuit-board cliché (no neon, no green, no glow).

OWN-WORLD: black velvet #141010 with a fine pile texture for masthead, footer and code; gold #C8A13A drawn as fine traces, via pads, granules and twisted cord; pale gold #E8CF8A for small text on velvet; garnet #7A1520 for links, current states and actions on white; gold ink #8A6512 for gold as text on white. Bodoni Moda italic display, Literata reading, Hanken Grotesk for UI labels; nav and datelines in tracked serif capitals. Pure white reading ground, never cream.

STORY: The visitor knows within a glance whose site this is and where it is from, reads the post without distraction, and finds the next post, the resume or the chat from the same velvet masthead.

FIRST VIEWPORT: Post page at 1440×900. Velvet masthead about 480px tall. In the margin column an upright faceted heart (about 340px) made of gold circuit traces (orthogonal runs, chamfered corners, via rings, pads, a few braces and brackets) inside a crisp gold outline, the post number as the label on a chip-style pad in the middle. `<hf/>` mark top left of the reading column, Home/Blog/Chat/Resume top right in tracked capitals, the current page underlined in gold. Title in white Bodoni Moda italic on balanced lines; pale-gold dateline (date, read time, author). A twisted gold cord closes the velvet. Below on white: "In this post" in the margin, the current section in garnet marked with a tiny faceted heart; the 68ch Literata column. Signature motion: once per visit a single pale-gold pulse runs along one trace from the heart's edge into the number's pad.

FORM: "Ouro de Viana", Impeccable's pick (card 2 of the world round), seed:736c2bbf6b622151; heart treatment "Circuito", chosen from a seven-card heart round (.impeccable/mocks/decision/h-circuito.html), seed: none (pinned) "can we get some inspiration from the event I organized, 2025.euruko.org".

FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance
