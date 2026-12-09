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

THESIS: The frame is black velvet hung with Viana gold, the filigree heart and chains the mordomas wear at the Romaria d'Agonia; the reading column stays plain white. It refuses the category default (a centred grey blog column, thin sticky nav, card grid) and refuses jeweller's-window luxury: no gold gradients, glows or glass.

OWN-WORLD: black velvet #141010 with a fine grain for masthead, footer and code; gold #C8A13A drawn as fine wire, granules and twisted cord; pale gold #E8CF8A for small text on velvet; garnet #7A1520 for links, current states and actions on white; gold ink #8A6512 for gold as text on white. Bodoni Moda italic display, Literata reading, Hanken Grotesk for UI labels; nav and datelines in tracked serif capitals. Pure white reading ground, never cream.

STORY: The visitor knows within a glance whose site this is and where it is from, reads the post without distraction, and finds the next post, the resume or the chat from the same velvet masthead.

FIRST VIEWPORT: Post page at 1440×900. Velvet masthead about 480px tall. In the margin column a gold chain hangs from the top edge holding a filigree Viana heart pendant (about 280px) with the post number in pale gold inside, a festoon of granule beads either side. `<hf/>` mark top left of the reading column, Home/Blog/Chat/Resume top right in tracked capitals, the current page underlined in gold. Title in white Bodoni Moda italic about 88px on balanced lines; pale-gold dateline (date, read time, author). A twisted gold cord closes the velvet. Below on white: "In this post" in the margin, the current section in garnet marked with a small gold heart; the 68ch Literata column. Signature motion: once per visit the pendant swings in and settles on its chain.

FORM: "Ouro de Viana", Impeccable's pick (card 2 of the decision page), seed:736c2bbf6b622151.

FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance
