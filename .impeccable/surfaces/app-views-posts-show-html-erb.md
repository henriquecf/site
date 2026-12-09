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

THESIS: A personal site dressed in the Traje à Vianesa of the author's hometown. The festival costume owns the frame, and the reading column stays plain white. It refuses the category default: a centred grey-on-white blog column with a thin sticky nav and a card grid.

OWN-WORLD: flat lavradeira red wool #A3121D masthead; black wool #161212 running head carrying a repeating embroidered apron band (red/yellow/green diamonds, blue-and-white crosses, running-stitch edges); filigree gold #C69A2C (#A07816 as ink on white) for numerals, rules and the Viana-heart filigree divider; blue #1F3E8C and green #1E6B3C appear only inside the embroidery. Gloock display, Literata reading, Hanken Grotesk for nav and labels. Pure white reading ground, never cream.

STORY: The visitor knows within a glance whose site this is and where it is from, reads the post without distraction, and finds the next post, the resume or the chat from the same red masthead.

FIRST VIEWPORT: Post page at 1440×900. Red masthead full width: `<hf/>` mark top left (gold slash), Home/Blog/Chat/Resume top right with a gold underline on the current page; below on the grid, gold "Nº <post number>" in the 248px margin column, the title in Gloock ~74px on balanced lines in the reading column, small-caps dateline under it. Then the 40px embroidered band. Then a left margin "In this post" list of the post's headings with gold numerals, and the reading column (68ch, Literata 18px/1.7) opening with the italic standfirst. The primary action is reading; the margin list is the navigation.

FORM: "Traje à Vianesa", candidate 7 of the grounded list, seed:ea2880a5bab1fe51.

FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance
