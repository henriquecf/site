---
name: hencf.org
description: "Henrique Cardoso de Faria's site in the Ouro de Viana world: a black velvet frame drawn in Viana gold, with a circuit heart routed in gold traces and a twisted gold cord, around a plain white reading column."
colors:
  velvet: "#141010"
  gold: "#C8A13A"
  gold-pale: "#E8CF8A"
  gold-ink: "#8A6512"
  on-velvet: "#FFFFFF"
  on-velvet-soft: "#E6DECC"
  garnet: "#7A1520"
  garnet-deep: "#5A0E17"
  paper: "#FFFFFF"
  ink: "#1B1813"
  ink-soft: "#57503F"
  mute: "#6B6352"
  hair: "#E8E2D3"
  tint: "#F7F4EC"
  code-text: "#EDE7D9"
typography:
  display:
    fontFamily: "'Bodoni Moda', 'Bodoni 72', Didot, 'Iowan Old Style', Georgia, serif"
    fontSize: "clamp(2.75rem, 0.6rem + 5.2vw, 5.5rem)"
    fontWeight: 400
    lineHeight: 1
    letterSpacing: "-0.015em"
    fontVariation: "\"opsz\" 56"
  display-medium:
    fontFamily: "'Bodoni Moda', 'Bodoni 72', Didot, 'Iowan Old Style', Georgia, serif"
    fontSize: "clamp(2.375rem, 0.6rem + 4.3vw, 4.5rem)"
    fontWeight: 400
    lineHeight: 1
    letterSpacing: "-0.015em"
    fontVariation: "\"opsz\" 56"
  display-long:
    fontFamily: "'Bodoni Moda', 'Bodoni 72', Didot, 'Iowan Old Style', Georgia, serif"
    fontSize: "clamp(2.125rem, 0.6rem + 3.5vw, 3.75rem)"
    fontWeight: 400
    lineHeight: 1
    letterSpacing: "-0.015em"
    fontVariation: "\"opsz\" 56"
  headline:
    fontFamily: "'Bodoni Moda', 'Bodoni 72', Didot, 'Iowan Old Style', Georgia, serif"
    fontSize: "clamp(1.625rem, 1.25rem + 1vw, 2.125rem)"
    fontWeight: 500
    lineHeight: 1.15
    letterSpacing: "-0.005em"
  margin-title:
    fontFamily: "'Bodoni Moda', 'Bodoni 72', Didot, 'Iowan Old Style', Georgia, serif"
    fontSize: "1.75rem"
    fontWeight: 500
    lineHeight: 1.15
    letterSpacing: "-0.005em"
  entry-title:
    fontFamily: "'Bodoni Moda', 'Bodoni 72', Didot, 'Iowan Old Style', Georgia, serif"
    fontSize: "clamp(1.5rem, 1.2rem + 0.7vw, 1.9375rem)"
    fontWeight: 400
    lineHeight: 1.2
  title:
    fontFamily: "'Bodoni Moda', 'Bodoni 72', Didot, 'Iowan Old Style', Georgia, serif"
    fontSize: "1.375rem"
    fontWeight: 500
    lineHeight: 1.15
    letterSpacing: "-0.005em"
  numeral:
    fontFamily: "'Bodoni Moda', 'Bodoni 72', Didot, 'Iowan Old Style', Georgia, serif"
    fontSize: "1.1875rem"
    fontWeight: 600
    lineHeight: 1.6
    fontFeature: "\"tnum\""
  lede:
    fontFamily: "Literata, 'Iowan Old Style', Georgia, serif"
    fontSize: "clamp(1.125rem, 1rem + 0.4vw, 1.3125rem)"
    fontWeight: 400
    lineHeight: 1.5
  standfirst:
    fontFamily: "Literata, 'Iowan Old Style', Georgia, serif"
    fontSize: "1.25rem"
    fontWeight: 400
    lineHeight: 1.55
  body:
    fontFamily: "Literata, 'Iowan Old Style', Georgia, serif"
    fontSize: "1.125rem"
    fontWeight: 400
    lineHeight: 1.7
  body-small:
    fontFamily: "Literata, 'Iowan Old Style', Georgia, serif"
    fontSize: "1rem"
    fontWeight: 400
    lineHeight: 1.6
  capitals:
    fontFamily: "Literata, 'Iowan Old Style', Georgia, serif"
    fontSize: "0.8125rem"
    fontWeight: 500
    lineHeight: 1.5
    letterSpacing: "0.16em"
  nav:
    fontFamily: "Literata, 'Iowan Old Style', Georgia, serif"
    fontSize: "0.875rem"
    fontWeight: 500
    lineHeight: 1
    letterSpacing: "0.14em"
  ui:
    fontFamily: "'Hanken Grotesk', ui-sans-serif, system-ui, sans-serif"
    fontSize: "0.9375rem"
    fontWeight: 600
    lineHeight: 1.4
  label:
    fontFamily: "'Hanken Grotesk', ui-sans-serif, system-ui, sans-serif"
    fontSize: "0.75rem"
    fontWeight: 600
    lineHeight: 1.4
    letterSpacing: "0.16em"
  mono:
    fontFamily: "ui-monospace, SFMono-Regular, 'Cascadia Code', Menlo, Consolas, monospace"
    fontSize: "0.875rem"
    fontWeight: 400
    lineHeight: 1.6
rounded:
  focus: "2px"
  sm: "3px"
  md: "4px"
  bubble: "14px"
  pill: "999px"
spacing:
  step: "1.5rem"
  edge: "clamp(1.25rem, 6.7vw, 6rem)"
  margin-column: "clamp(11rem, 25vw, 22.5rem)"
  gutter: "clamp(2rem, 7vw, 6.25rem)"
  measure: "68ch"
  container: "90rem"
components:
  masthead:
    backgroundColor: "{colors.velvet}"
    textColor: "{colors.on-velvet}"
    typography: "{typography.display}"
  nav-link:
    textColor: "{colors.on-velvet-soft}"
    typography: "{typography.nav}"
    padding: "0.4rem 0 0.45rem"
  nav-link-current:
    textColor: "{colors.on-velvet}"
    typography: "{typography.nav}"
  dateline:
    textColor: "{colors.gold-pale}"
    typography: "{typography.capitals}"
  button-primary:
    backgroundColor: "{colors.garnet}"
    textColor: "{colors.on-velvet}"
    typography: "{typography.ui}"
    rounded: "{rounded.md}"
    padding: "0.7rem 1.4rem"
  button-primary-hover:
    backgroundColor: "{colors.garnet-deep}"
    textColor: "{colors.on-velvet}"
  button-outline:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.garnet}"
    typography: "{typography.ui}"
    rounded: "{rounded.pill}"
    padding: "0.3rem 0.95rem"
  button-outline-hover:
    backgroundColor: "{colors.garnet}"
    textColor: "{colors.on-velvet}"
  button-on-velvet:
    backgroundColor: "{colors.velvet}"
    textColor: "{colors.gold-pale}"
    typography: "{typography.ui}"
    rounded: "{rounded.pill}"
    padding: "0.55rem 1.15rem"
  button-on-velvet-hover:
    backgroundColor: "{colors.gold}"
    textColor: "{colors.velvet}"
  chip-suggestion:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.ink}"
    rounded: "{rounded.md}"
    padding: "0.5rem 1rem"
  chip-suggestion-hover:
    textColor: "{colors.garnet}"
  input-chat:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.ink}"
    rounded: "{rounded.md}"
    padding: "0.7rem 1.05rem"
  input-search:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.ink}"
    padding: "0.4rem 0"
  chat-bubble-user:
    backgroundColor: "{colors.velvet}"
    textColor: "{colors.on-velvet}"
    rounded: "{rounded.bubble}"
    padding: "0.7rem 1rem"
  code-block:
    backgroundColor: "{colors.velvet}"
    textColor: "{colors.code-text}"
    typography: "{typography.mono}"
    rounded: "{rounded.md}"
    padding: "1.15rem 1.3rem"
  code-inline:
    backgroundColor: "{colors.tint}"
    textColor: "{colors.ink}"
    rounded: "{rounded.md}"
    padding: "0.08em 0.35em"
---

# Design System: hencf.org

## Overview

**Creative North Star: "Ouro de Viana"**

The frame is black velvet and Viana gold, the colours the mordomas wear at the Romaria d'Agonia in Viana do Castelo, and the heart at its centre is a circuit: the Viana heart cut into facets and routed inside with gold traces, a heart of code. Every page opens under the same velvet masthead, where the circuit heart sits in the margin column: a faceted gold outline around a seeded maze of traces, vias, pads and a few code glyphs (braces, brackets, chevrons), with a chip pad in the middle carrying the post's number (or `hf`) in pale gold and an edge connector on its right facet. A twisted gold cord closes the velvet; the same cord opens the velvet footer. Between them, the reading column is plain white and quiet. The gold is always drawn, never poured: fine traces, via rings, small pads and granules, twisted cord, in one flat gold. The trace vocabulary carries into the page: trace rules above sections, a connector trace along code blocks, traces and vias in the chat.

Density is that of a well-set book: a wide margin column on the left carries section titles, the post's contents and notes, and a 68ch Literata column carries the text. Display type is Bodoni Moda italic, held at a moderate optical size so its hairlines stay visible on velvet. Garnet is the one active color on white: links, the section being read, primary actions, focus and caret. Velvet returns inside the white page only where the reader's eye should feel a change of material: code blocks and the reader's own chat messages.

Motion is a single authored moment: on the first page of a visit a pale-gold pulse runs in from the edge connector along its trace into the chip, and the chip's outline flares and settles. The chat's breathing "Thinking" is the only other animation. Everything else is 0.15 to 0.2s color, border and opacity transitions.

**Key Characteristics:**
- Black velvet (with a fine warm pile texture) for masthead, footer, code and the reader's chat bubble; pure white for reading, never cream.
- Viana gold as traces, vias, pads, granules and cord: hairline strokes, open rings and small filled shapes in one flat gold.
- A faceted circuit heart in the masthead's margin column, with one pulse into its chip per visit.
- Bodoni Moda italic display, Literata reading, Hanken Grotesk for small UI; tracked serif capitals for nav, datelines and the contents heading.
- A two-column book grid: margin column plus a 68ch reading column, collapsing to one column under 900px.
- Garnet for everything you can act on, on white.

## Colors

A near-black velvet and one gold, set against pure white, with garnet as the single action color on the white page.

### Primary
- **Viana Gold** (gold): the ornament color. The circuit heart (outline, traces, vias, pads, glyphs, chip outline, edge connector), the twisted cord, trace rules above post sections and as the horizontal rule, the connector trace along code blocks, the dateline granules, the slash in the hf mark, the blockquote mark, table header rules, the contents rule, the small contents heart, the chat's turn traces and via rings, the focus trace round the chat input and the Send pad's inner hairline, the 1.5px outline round the portrait, scrollbar thumbs on velvet. Never set as running text on white (too light to read there).
- **Pale Gold** (gold-pale): gold as small text on velvet. Datelines, the hf mark (in angle brackets), the label on the heart's chip, the once-a-visit pulse, footer capitals, focus rings inside velvet, and the selection highlight on white.
- **Gold Ink** (gold-ink): gold as text on white. Post numbers in lists, list markers, the "Nº" before neighbouring posts, the chat's reasoning toggle and its chevron, the page scrollbar thumb.

### Secondary
- **Garnet** (garnet): links, hover on titles, the current contents entry, the primary button, outline buttons, focus outlines and the caret on white, the resume's print rule and section titles.
- **Deep Garnet** (garnet-deep): hover for garnet links and the primary button.

### Neutral
- **Black Velvet** (velvet): masthead, footer, code blocks, the reader's chat bubble, theme color, and the fill inside the heart's vias and chip. Masthead, footer and code blocks carry the velvet-pile tile (a procedural WebP shown at 256px, its mean held at #141010 so contrast is unchanged).
- **White on Velvet** (on-velvet): titles, current nav item and links on velvet.
- **Soft Cream on Velvet** (on-velvet-soft): resting nav items and the masthead lede.
- **Paper** (paper): the reading ground and surfaces of inputs, chips and outline buttons.
- **Ink** (ink): headings and body text. Neutrals are warmed from the gold, not grey.
- **Soft Ink** (ink-soft): secondary prose (excerpts, descriptions, blockquotes, resting contents links), input borders.
- **Mute** (mute): labels, dates, meta lines, placeholders.
- **Hair** (hair): 1px dividers between entries, rows and contents items; chip and card borders.
- **Tint** (tint): inline code and the chat's system prompt panel.
- **Code Text** (code-text): text in code blocks on velvet. Syntax tokens use gold for keywords and the stones a Viana jeweller sets beside it: pearl-green strings, sapphire functions, coral numbers and variables, amethyst symbols, muted italic comments (values in the sidecar).

### Named Rules
**The Drawn Gold Rule.** Gold is a stroke, a ring or a small filled shape (pad, granule) in one flat color. No gold gradients, glows, metallic sheens, glass or blur, anywhere.

**The White Page Rule.** The reading ground is pure white (#FFFFFF). Warmth comes from the gold-tinted neutrals and the ornaments, never from a cream or paper-colored background.

**The Garnet Acts Rule.** On white, garnet is the only color for links, buttons and "you are here". Gold on white decorates, numbers, or labels a quiet disclosure (the chat's reasoning toggle, which turns garnet on hover); it never marks a link.

## Typography

**Display Font:** Bodoni Moda (with Bodoni 72, Didot, Iowan Old Style, Georgia), variable weight and optical size, self-hosted, roman and italic.
**Body Font:** Literata (with Iowan Old Style, Georgia), variable, roman and italic.
**Label Font:** Hanken Grotesk (with ui-sans-serif, system-ui) for small UI: buttons, labels, meta, tables, chat chrome.
**Mono:** the platform monospace stack.

**Character:** A high-contrast Didone italic, as fine as filigree wire at display sizes, over a sturdy, warm reading serif. The sans only ever works small and never sets prose.

### Hierarchy
- **Display** (italic, 400, clamp 2.75 to 5.5rem, line-height 1, opsz held at 56): page titles in white on velvet, max 15ch. Long post titles step down to the medium (max 17ch) and long (max 21ch) sizes so the masthead stays one glance deep. Under 900px opsz follows the size; under 560px the weight steps to 500 so the hairlines hold.
- **Headline** (roman, 500, clamp 1.625 to 2.125rem, 1.15): post section headings, each preceded by a 120px gold trace rule.
- **Margin Title** (italic, 500, 1.75rem, 1.15): section titles set in the margin column beside their content, with an 84px trace rule beneath.
- **Entry Title** (italic, 400, clamp 1.5 to 1.9375rem, 1.2): post titles in lists; 1.3125rem in compact lists. Neighbouring-post titles use the same italic at 1.375rem.
- **Title** (roman, 500, 1.375rem): h3 in prose and project cards; row and uses names are Bodoni at 1.1875 to 1.25rem.
- **Numeral** (Bodoni 600, 1.1875rem, tabular): the post number before each entry, in gold ink.
- **Lede** (Literata italic, clamp 1.125 to 1.3125rem, 1.5, max 52ch): the line under a masthead title.
- **Standfirst** (Literata, 1.25rem, 1.55): the opening paragraph of a post or page.
- **Body** (Literata, 1.125rem, 1.7; 1.0625rem under 560px): post text, at a 68ch measure. Secondary text (1rem, 1.6) carries a 64ch measure.
- **Capitals** (Literata 500, 0.8125rem, tracked 0.16em, uppercase): datelines, the contents heading, footer line, chat reasoning toggle. Nav uses the same capitals at 0.875rem, 0.14em.
- **Label** (Hanken Grotesk 600, 0.75rem, tracked 0.16em, uppercase): form labels, "Try asking", table headers, resume skill names.
- **Chip label** (Hanken Grotesk 600, lining tabular figures, pale gold): the post number on the heart's chip, 31 board units tracked 0.14em (27 for three digits); `hf` where there is no number, tracked 0.06em. On phones it grows to 44 (40 for three digits) so it stays about 11px at the smallest heart.

### Named Rules
**The Serif Capitals Rule.** Navigation, datelines and the contents heading are tracked Literata capitals, not sans. The sans is for controls and small labels only.

**The Italic Title Rule.** Titles that name a page or a post are set in Bodoni Moda italic. Section headings inside a post stay roman, so the two never compete.

## Layout

A centred container (max 90rem) with an outer edge of clamp(1.25rem, 6.7vw, 6rem) holds two columns: the margin column (clamp(11rem, 25vw, 22.5rem)) and the reading column, separated by a gutter of clamp(2rem, 7vw, 6.25rem). The reading column holds a 68ch measure. The margin column carries section titles, the post's contents (sticky 1.5rem from the top), search and notes, and in the masthead it is where the heart sits.

The masthead uses the same grid: the hf mark (in angle brackets) left and the nav right on a 5rem bar over the reading column, the title block centred vertically below, the circuit heart (0.94 times the margin column wide) 3.75rem from the top, centred on the margin column. The masthead is tall enough for the heart to clear the cord.

Vertical rhythm is built on a 1.5rem step: pages pad 1.75 steps top and bottom, the footer sits 2 steps below the content. Prose paragraphs are 1.05rem apart; section headings open 2.75rem above.

Lists are ruled, not carded: post entries (a 4.25rem number column plus the title block), home rows and uses rows (a 13rem name column plus description), each divided by a 1px hair rule.

**Under 900px** the grid becomes one column; the margin column's content moves above the reading column, the contents becomes a collapsible panel with a drawn plus and minus, the heart shrinks (clamp(6.25rem, 26vw, 11rem)) and sits 1rem from the top in the top right corner, beside the stacked mark and nav, and the title runs full width below it. The bar reserves the heart's width plus 0.75rem on its right and the nav wraps to a second line rather than run under it. Small, the heart drops its fine traces and lone dots, draws its strokes in screen pixels (vector-effect: non-scaling-stroke; 1px traces, 1.5px outline) so none falls under a pixel, and enlarges its chip label. **Under 560px** rows go to one column, nav tightens to 0.75rem with 44px tap areas, and the dateline puts one part per line without granules.

**Print** (the resume): velvet, nav, heart, footer, contents and post navigation are removed; the masthead becomes black text over a 1.5pt garnet rule, type drops to 9.5 to 10.5pt, and entries avoid breaking inside.

## Elevation & Depth

The system is flat. Depth comes from material change, not shadow: velvet against white, and the velvet's own pile. There are no drop shadows on any surface. The only box-shadows in the build are lines: 1 to 1.5px garnet lines that thicken an input's border on focus, and the Send pad's 1px inset gold hairline (turned pale gold on keyboard focus, inside the site's 2px garnet focus outline).

### Named Rules
**The Material, Not Shadow Rule.** To set something apart, change its material (velvet ground, hair rule, gold trace), never lift it with a shadow or blur.

## Shapes

The page is rectilinear and ruled: hair dividers, gold traces over headings, straight-edged velvet bands. The ornament is a circuit: straight traces with corners chamfered at 45°, a faceted heart outline with mitred joins, round vias, small rounded-rect pads. Curves belong to the cord, the vias and the code glyphs. Code, cards, notices, images, the reasoning panel and the chat's controls (Send, suggestion chips, the chat input) take a slight 3 to 4px radius, square like pads. The remaining pills (999px) are the outline button and the button on velvet. The reader's chat bubble is 14px with a 3px tail corner at bottom right. The portrait is a circle ringed by a gold hairline offset 4px. Granules are 5px gold circles, used as separators in datelines and in the eyes of the cord.

## Components

### Buttons
Garnet on white, gold on velvet.
- **Shape:** the chat's Send is a square pad (4px); outline and on-velvet buttons are full pills (999px).
- **Primary (Send):** garnet fill with a 1px inset gold hairline at 65%, white Hanken Grotesk 600 at 0.9375rem, 0.7rem by 1.4rem, 4px radius. Hover deepens to deep garnet. Keyboard focus: the site's 2px garnet outline at 3px offset, with the hairline turned pale gold. Disabled at 55% opacity.
- **Outline:** white fill, 1.5px garnet border, garnet text at 0.8125rem; hover and "copied" state fill garnet with white text.
- **On velvet:** transparent with a 1px gold border, pale gold text; hover fills gold with velvet text.
- **Text button:** garnet underlined text with the link underline treatment (clear chat).
- **Focus:** 2px garnet outline, 3px offset (pale gold inside velvet).

### Links
Garnet with a 1px underline at 0.2em offset, the underline at 40% of the text color; hover deepens to deep garnet and makes the underline solid. On velvet, links are white with a 70% gold underline and turn pale gold on hover. Link groups (home links, footer links, post navigation links) are Hanken Grotesk 600 at 0.9375rem, spaced 1.75 to 2rem apart.

### Chips
- **Style:** chat suggestions; white, 4px radius, 1px hair border, ink text in Hanken Grotesk 0.9375rem.
- **State:** hover turns border and text garnet.

### Cards / Containers
- **Corner Style:** 4px.
- **Background:** paper.
- **Shadow Strategy:** none (see Elevation & Depth).
- **Border:** 1px hair; the chat error notice uses a 45% garnet border instead.
- **Internal Padding:** about 1.1rem (share cards), 0.8rem by 1rem (notices).

### Inputs / Fields
- **Search:** no box; a 1.5px soft-ink rule beneath, italic mute placeholder. Focus turns the rule garnet and doubles it.
- **Chat input:** white, 4px radius, 1.5px soft-ink border, Literata 1.0625rem, italic placeholder. Focus turns the border garnet with a 1px garnet ring, and a 1px gold trace rings the field 3px outside it, like a pad's outline on the heart.

### Navigation
- **Site nav:** Home, Blog, Chat, Resume in tracked Literata capitals in the velvet masthead, soft cream at rest. Hover brings white with a 55% gold underline; the current page is white with a solid 1px gold underline.
- **Contents ("In this post"):** a sticky margin panel. Garnet capitals over a 1px gold rule; items in soft ink separated by hair rules. The section being read is garnet, weight 600, marked by a tiny circuit heart (the faceted outline and its chip, in a 14 by 17px box) in a 1.875rem leading column.
- **Post navigation:** a centred trace rule, then previous and next posts in two columns (next aligned right), each with its gold-ink "Nº" and italic title, then a hair-ruled line of "All posts" and "Follow by RSS".

### Masthead (signature)
Velvet with pile, the circuit heart, the bar, the title block and the cord. The title block is display type, an optional italic lede, then a dateline of pale-gold capitals with 5px gold granules between the parts (home: title, role and place; post: date, read time, author; blog: post count). The resume puts a plain contact line in the dateline's place.

### Circuit Heart (signature)
An inline SVG on a 400 by 440 board, drawn in currentColor gold (shared/_heart, geometry in HeartHelper): a faceted heart outline (18 points, mitred, 2.2 units), inside it a maze of traces (1.7 units, round caps, corners chamfered at 45°) grown by a seeded random walk on a 10-unit grid, so every page draws the same board. Traces end in vias (open rings filled velvet), solder dots or small pads; eight code glyphs (open and close braces, brackets and chevrons) hide among them, and short traces and lone dots are marked fine. In the middle sits the chip: a 124 by 52 pad with a velvet fill, gold outline, a pin-one dot and three pins a side, carrying the chip label (the post number, or `hf`). One trace runs from an edge connector on the right facet into the chip's middle pin. Decorative only (aria-hidden); pages state the post number in text.

Once per visit (sessionStorage "pulsed", which adds html.pulse for 2.6s) and only under prefers-reduced-motion: no-preference, a 3px pale-gold dash runs along the connector trace into the chip (1.15s, cubic-bezier(0.45, 0, 0.3, 1), after 0.45s), then the chip's outline flares pale gold at 3 units and settles to gold at 1.6 (0.75s ease-out). At rest the pulse isn't drawn.

### Ornaments
- **Twisted cord:** two crossing gold wires with a granule in each eye, a 56 by 24px repeat; closes the masthead and opens the footer.
- **Trace rule:** a 120 by 10px gold trace: a pad, a straight run, a 45° jog and a via. Above each post section, under margin titles (84 by 7px), as the horizontal rule and before post navigation.
- **Blockquote mark:** a gold Bodoni open quote, italic soft-ink text.

### Code
Blocks sit on velvet with pile, 4px radius, code text at 0.875rem and 1.6, gold scrollbars, selection in gold. A gold connector trace (132 by 10px: three edge-connector fingers, a trace with a chamfered jog, a via) runs along the top edge, 1.3rem in (1rem in chat), and stays put while the code scrolls sideways. Inline code is mono on tint with a 1px hair border and 4px radius.

### Chat
The reader's message is a velvet bubble aligned right (max 85%, 92% on phones). The assistant's answer is unboxed body text over a 1px gold trace at 55% that ends at the right in a 7px via ring (gold, paper-filled), as on the heart. An empty answer reads "Thinking" in italic mute, breathing (opacity to 0.4, 1.6s, only when motion is allowed); a streaming reasoning summary folds into a small gold-ink capitals toggle over a white hair-bordered panel; the reasoning and system-prompt toggles are led by the heart's code chevron (8 by 10px, gold ink), which turns down 90° when open. Tool lookups are mute lines each led by a short trace ending in a via (16 by 8px).

### Footer
Velvet with pile, opened by the cord: the hf mark in the margin column, pale-gold capitals and the site's links (including "This design", which goes to /design, a page about why the site looks like this).

### Social cards
Each post's OG card (style "circuito-2") is drawn in the same world: velvet, the circuit heart pre-rendered at 440px with the post number on its chip in Hanken Grotesk 600 pale gold (tracked 0.14em), the title in white Bodoni Moda italic stepping down through 64, 54, 46, 40 and 34px and, if still too long, losing words behind an ellipsis, a tracked Literata byline, and the cord along the foot.

## Do's and Don'ts

### Do:
- **Do** fill the masthead and footer with velvet (#141010) plus the 256px velvet-pile tile, and close the velvet with the twisted gold cord.
- **Do** draw gold as 1 to 2.2px traces with 45° chamfered corners, via rings, small pads and granules, in the single gold token.
- **Do** use pale gold for any small text on velvet and gold ink for gold-colored text on white.
- **Do** put titles in Bodoni Moda italic and keep the display optical size at 56 on wide screens, weight 500 under 560px.
- **Do** set nav, datelines and the contents heading in tracked Literata capitals (0.14 to 0.16em).
- **Do** keep prose at a 68ch measure and secondary text at 64ch.
- **Do** separate list items with 1px hair rules instead of cards.
- **Do** mark the current page with a gold underline in the masthead and the current section with garnet and the small heart.
- **Do** keep the heart's pulse to once per visit and skip it under reduced motion; nothing else on the site animates for decoration.

### Don't:
- **Don't** use gold gradients, glows, metallic sheens, glass or backdrop blur.
- **Don't** use a cream or tinted reading background; the reading ground is #FFFFFF.
- **Don't** set gold (#C8A13A) as text on white; use gold ink or garnet.
- **Don't** add drop shadows to cards, buttons or images.
- **Don't** color links or buttons on white in anything but garnet.
- **Don't** set prose or headings in Hanken Grotesk.
- **Don't** put small spaced-capital labels above headings as kickers; labels live in the margin or on controls.
