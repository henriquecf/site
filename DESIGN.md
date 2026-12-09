---
name: hencf.org
description: "Henrique Cardoso de Faria's site in the Ouro de Viana world: a black velvet frame hung with Viana gold wire, granules and twisted cord, around a plain white reading column."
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
    rounded: "{rounded.pill}"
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
    rounded: "{rounded.pill}"
    padding: "0.5rem 1rem"
  chip-suggestion-hover:
    textColor: "{colors.garnet}"
  input-chat:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.ink}"
    rounded: "{rounded.pill}"
    padding: "0.7rem 1.15rem"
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

The frame is black velvet hung with Viana gold: the filigree heart, chains and beads the mordomas wear at the Romaria d'Agonia in Viana do Castelo. Every page opens under the same velvet masthead, where a filigree heart hangs on two chains in the margin column, framed by a festoon of hollow beads, holding a post's number (or the `hf` monogram) in pale gold. A twisted gold cord closes the velvet; the same cord opens the velvet footer. Between them, the reading column is plain white and quiet. The gold is always drawn, never poured: fine wire, soldered granules, twisted cord, in one flat gold.

Density is that of a well-set book: a wide margin column on the left carries section titles, the post's contents and notes, and a 68ch Literata column carries the text. Display type is Bodoni Moda italic, held at a moderate optical size so its hairlines stay visible on velvet. Garnet is the one active color on white: links, the section being read, primary actions, focus and caret. Velvet returns inside the white page only where the reader's eye should feel a change of material: code blocks and the reader's own chat messages.

Motion is a single authored moment: on the first page of a visit the heart swings in on its chain as a damped pendulum (1.25s) and settles. Everything else is 0.15 to 0.2s color and border transitions.

**Key Characteristics:**
- Black velvet (with a fine warm grain) for masthead, footer, code and the reader's chat bubble; pure white for reading, never cream.
- Viana gold as wire, granules and cord: hairline strokes and small filled dots in one flat gold.
- A filigree heart pendant in the masthead's margin column, swinging in once per visit.
- Bodoni Moda italic display, Literata reading, Hanken Grotesk for small UI; tracked serif capitals for nav, datelines and the contents heading.
- A two-column book grid: margin column plus a 68ch reading column, collapsing to one column under 900px.
- Garnet for everything you can act on, on white.

## Colors

A near-black velvet and one gold, set against pure white, with garnet as the single action color on the white page.

### Primary
- **Viana Gold** (gold): the ornament color. Wire, granules, cord, the pendant, flourishes above post sections, the blockquote mark, table header rules, the contents wire, the 1.5px outline round the portrait, scrollbar thumbs on velvet. Never set as running text on white (too light to read there).
- **Pale Gold** (gold-pale): gold as small text on velvet. Datelines, the `<hf/>` mark, the pendant's numeral, footer capitals, focus rings inside velvet, and the selection highlight on white.
- **Gold Ink** (gold-ink): gold as text on white. Post numbers in lists, list markers, the "Nº" before neighbouring posts, the chat's reasoning toggle, the page scrollbar thumb.

### Secondary
- **Garnet** (garnet): links, hover on titles, the current contents entry, the primary button, outline buttons, focus outlines and the caret on white, the resume's print rule and section titles.
- **Deep Garnet** (garnet-deep): hover for garnet links and the primary button.

### Neutral
- **Black Velvet** (velvet): masthead, footer, code blocks, the reader's chat bubble, theme color. Always carries the velvet-grain tile (240px) when it fills a surface.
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
**The Drawn Gold Rule.** Gold is a stroke or a granule in one flat color. No gold gradients, glows, metallic sheens, glass or blur, anywhere.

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
- **Headline** (roman, 500, clamp 1.625 to 2.125rem, 1.15): post section headings, each preceded by a 120px gold-wire flourish.
- **Margin Title** (italic, 500, 1.75rem, 1.15): section titles set in the margin column beside their content, with an 84px flourish beneath.
- **Entry Title** (italic, 400, clamp 1.5 to 1.9375rem, 1.2): post titles in lists; 1.3125rem in compact lists. Neighbouring-post titles use the same italic at 1.375rem.
- **Title** (roman, 500, 1.375rem): h3 in prose and project cards; row and uses names are Bodoni at 1.1875 to 1.25rem.
- **Numeral** (Bodoni 600, 1.1875rem, tabular): the post number before each entry, in gold ink.
- **Lede** (Literata italic, clamp 1.125 to 1.3125rem, 1.5, max 52ch): the line under a masthead title.
- **Standfirst** (Literata, 1.25rem, 1.55): the opening paragraph of a post or page.
- **Body** (Literata, 1.125rem, 1.7; 1.0625rem under 560px): post text, at a 68ch measure. Secondary text (1rem, 1.6) carries a 64ch measure.
- **Capitals** (Literata 500, 0.8125rem, tracked 0.16em, uppercase): datelines, the contents heading, footer line, chat reasoning toggle. Nav uses the same capitals at 0.875rem, 0.14em.
- **Label** (Hanken Grotesk 600, 0.75rem, tracked 0.16em, uppercase): form labels, "Try asking", table headers, resume skill names.

### Named Rules
**The Serif Capitals Rule.** Navigation, datelines and the contents heading are tracked Literata capitals, not sans. The sans is for controls and small labels only.

**The Italic Title Rule.** Titles that name a page or a post are set in Bodoni Moda italic. Section headings inside a post stay roman, so the two never compete.

## Layout

A centred container (max 90rem) with an outer edge of clamp(1.25rem, 6.7vw, 6rem) holds two columns: the margin column (clamp(11rem, 25vw, 22.5rem)) and the reading column, separated by a gutter of clamp(2rem, 7vw, 6.25rem). The reading column holds a 68ch measure. The margin column carries section titles, the post's contents (sticky 1.5rem from the top), search and notes, and in the masthead it is where the heart hangs.

The masthead uses the same grid: the `<hf/>` mark left and the nav right on a 5rem bar over the reading column, the title block centred vertically below, the pendant (1.5 times the margin column wide) hung from the top edge over the margin column. The masthead is tall enough for the heart to clear the cord.

Vertical rhythm is built on a 1.5rem step: pages pad 1.75 steps top and bottom, the footer sits 2 steps below the content. Prose paragraphs are 1.05rem apart; section headings open 2.75rem above.

Lists are ruled, not carded: post entries (a 4.25rem number column plus the title block), home rows and uses rows (a 13rem name column plus description), each divided by a 1px hair rule.

**Under 900px** the grid becomes one column; the margin column's content moves above the reading column, the contents becomes a collapsible panel with a drawn plus and minus, the pendant shrinks (clamp(10rem, 24vw, 13rem)) and hangs in the top right corner beside the stacked mark and nav, its festoon removed, and the title runs full width below it. **Under 560px** rows go to one column, nav tightens to 0.75rem with 44px tap areas, and the dateline puts one part per line without granules.

**Print** (the resume): velvet, nav, pendant, footer, contents and post navigation are removed; the masthead becomes black text over a 1.5pt garnet rule, type drops to 9.5 to 10.5pt, and entries avoid breaking inside.

## Elevation & Depth

The system is flat. Depth comes from material change, not shadow: velvet against white, and the velvet's own grain. There are no drop shadows on any surface. The only box-shadows in the build are 1 to 1.5px garnet lines that thicken an input's border on focus.

### Named Rules
**The Material, Not Shadow Rule.** To set something apart, change its material (velvet ground, hair rule, gold wire), never lift it with a shadow or blur.

## Shapes

The page is rectilinear and ruled: hair dividers, gold wire under headings, straight-edged velvet bands. Curves belong to the ornament (heart, chain links, beads, cord) and to controls. Code, cards, notices, images and the reasoning panel take a slight 3 to 4px radius. Interactive controls (buttons, chips, the chat input) are full pills (999px). The reader's chat bubble is 14px with a 3px tail corner at bottom right. The portrait is a circle ringed by a gold hairline offset 4px. Granules are 5px gold circles, used as separators in datelines and as bullets before chat tool lookups.

## Components

### Buttons
Quiet pills; garnet on white, gold on velvet.
- **Shape:** full pill (999px).
- **Primary:** garnet fill, white Hanken Grotesk 600 at 0.9375rem, 0.7rem by 1.4rem. Hover deepens to deep garnet. Disabled at 55% opacity.
- **Outline:** white fill, 1.5px garnet border, garnet text at 0.8125rem; hover and "copied" state fill garnet with white text.
- **On velvet:** transparent with a 1px gold border, pale gold text; hover fills gold with velvet text.
- **Text button:** garnet underlined text with the link underline treatment (clear chat).
- **Focus:** 2px garnet outline, 3px offset (pale gold inside velvet).

### Links
Garnet with a 1px underline at 0.2em offset, the underline at 40% of the text color; hover deepens to deep garnet and makes the underline solid. On velvet, links are white with a 70% gold underline and turn pale gold on hover. Link groups (home links, footer links, post navigation links) are Hanken Grotesk 600 at 0.9375rem, spaced 1.75 to 2rem apart.

### Chips
- **Style:** chat suggestions; white pill, 1px hair border, ink text in Hanken Grotesk 0.9375rem.
- **State:** hover turns border and text garnet.

### Cards / Containers
- **Corner Style:** 4px.
- **Background:** paper.
- **Shadow Strategy:** none (see Elevation & Depth).
- **Border:** 1px hair; the chat error notice uses a 45% garnet border instead.
- **Internal Padding:** about 1.1rem (share cards), 0.8rem by 1rem (notices).

### Inputs / Fields
- **Search:** no box; a 1.5px soft-ink rule beneath, italic mute placeholder. Focus turns the rule garnet and doubles it.
- **Chat input:** white pill with a 1.5px soft-ink border, Literata 1.0625rem, italic placeholder. Focus turns the border garnet with a 1px garnet ring.

### Navigation
- **Site nav:** Home, Blog, Chat, Resume in tracked Literata capitals in the velvet masthead, soft cream at rest. Hover brings white with a 55% gold underline; the current page is white with a solid 1px gold underline.
- **Contents ("In this post"):** a sticky margin panel. Garnet capitals over a gold wire; items in soft ink separated by hair rules. The section being read is garnet, weight 600, marked by a small gold Viana heart (14 by 17px) in a 1.875rem leading column.
- **Post navigation:** a centred flourish, then previous and next posts in two columns (next aligned right), each with its gold-ink "Nº" and italic title, then a hair-ruled line of "All posts" and "Follow by RSS".

### Masthead (signature)
Velvet with grain, the pendant, the bar, the title block and the cord. The title block is display type, an optional italic lede, then a dateline of pale-gold capitals with 5px gold granules between the parts (home: title, role and place; post: date, read time, author; blog: post count). The resume puts a plain contact line in the dateline's place.

### Viana Heart Pendant (signature)
An inline SVG drawn in currentColor gold: two chains of alternating oval and bar links running from above the top edge to a bail, a heart framed by a granulated rim, a main wire, a twisted wire and an inner wire, mirrored scrolls, soldered granules and a three-leaf flame at its notch; on wide screens a festoon of hollow beads hangs either side. It holds the post number (Bodoni Moda 500, pale gold, lining numerals) or an italic `hf` monogram. Decorative only (aria-hidden); pages state the post number in text. It swings in once per visit (rotate 5.5° to 0° about the chain top, damped, 1.25s ease-in-out) and only when motion is allowed.

### Ornaments
- **Twisted cord:** two crossing gold wires with a granule in each eye, a 56 by 24px repeat; closes the masthead and opens the footer.
- **Flourish:** a 120px wave of gold wire with a centre granule; above each post section, under margin titles (84px), as the horizontal rule and before post navigation.
- **Blockquote mark:** a gold Bodoni open quote, italic soft-ink text.

### Code
Blocks sit on velvet with grain, 4px radius, code text at 0.875rem and 1.6, gold scrollbars, selection in gold. Inline code is mono on tint with a 1px hair border and 4px radius.

### Chat
The reader's message is a velvet bubble aligned right (max 85%, 92% on phones). The assistant's answer is unboxed body text with a hair rule beneath. An empty answer reads "Thinking" in italic mute, breathing; a streaming reasoning summary folds into a small gold-ink capitals toggle over a white hair-bordered panel; tool lookups are mute lines each led by a gold granule.

## Do's and Don'ts

### Do:
- **Do** fill the masthead and footer with velvet (#141010) plus the 240px grain tile, and close the velvet with the twisted gold cord.
- **Do** draw gold as 1 to 2.6px wire and small filled granules, in the single gold token.
- **Do** use pale gold for any small text on velvet and gold ink for gold-colored text on white.
- **Do** put titles in Bodoni Moda italic and keep the display optical size at 56 on wide screens, weight 500 under 560px.
- **Do** set nav, datelines and the contents heading in tracked Literata capitals (0.14 to 0.16em).
- **Do** keep prose at a 68ch measure and secondary text at 64ch.
- **Do** separate list items with 1px hair rules instead of cards.
- **Do** mark the current page with a gold underline in the masthead and the current section with garnet and the small heart.
- **Do** keep the pendant's swing to once per visit and skip it under reduced motion.

### Don't:
- **Don't** use gold gradients, glows, metallic sheens, glass or backdrop blur.
- **Don't** use a cream or tinted reading background; the reading ground is #FFFFFF.
- **Don't** set gold (#C8A13A) as text on white; use gold ink or garnet.
- **Don't** add drop shadows to cards, buttons or images.
- **Don't** color links or buttons on white in anything but garnet.
- **Don't** set prose or headings in Hanken Grotesk.
- **Don't** put small spaced-capital labels above headings as kickers; labels live in the margin or on controls.
