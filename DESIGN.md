---
name: hencf.org
description: "Henrique Cardoso de Faria's site, dressed in the Traje à Vianesa: a red wool frame, an embroidered running head, gold filigree, and a plain white reading column."
colors:
  wool: "#A3121D"
  wool-deep: "#7E0D16"
  black: "#161212"
  gold: "#C69A2C"
  gold-light: "#E9C46A"
  gold-ink: "#8A6512"
  on-red: "#FFFFFF"
  on-red-soft: "#F5DCDC"
  on-black-soft: "#D8CFCF"
  paper: "#FFFFFF"
  ink: "#1A1515"
  ink-soft: "#5C5050"
  mute: "#6E6262"
  hair: "#ECE4E4"
  tint: "#FBF3F3"
  code-text: "#EDE6E6"
  thread-red: "#C81E29"
  thread-yellow: "#E8B91E"
  thread-green: "#1E6B3C"
  thread-blue: "#1F3E8C"
typography:
  display:
    fontFamily: "Gloock, 'Iowan Old Style', Georgia, serif"
    fontSize: "clamp(2.375rem, 0.9rem + 4.2vw, 4.625rem)"
    fontWeight: 400
    lineHeight: 1.02
    letterSpacing: "-0.012em"
  numeral:
    fontFamily: "Gloock, 'Iowan Old Style', Georgia, serif"
    fontSize: "clamp(2rem, 1.4rem + 1.4vw, 2.75rem)"
    fontWeight: 400
    lineHeight: 1
    fontFeature: "\"lnum\""
  headline:
    fontFamily: "Gloock, 'Iowan Old Style', Georgia, serif"
    fontSize: "clamp(1.5rem, 1.2rem + 0.9vw, 1.8125rem)"
    fontWeight: 400
    lineHeight: 1.2
    letterSpacing: "-0.005em"
  title:
    fontFamily: "Gloock, 'Iowan Old Style', Georgia, serif"
    fontSize: "1.375rem"
    fontWeight: 400
    lineHeight: 1.2
    letterSpacing: "-0.005em"
  standfirst:
    fontFamily: "Literata, 'Iowan Old Style', Georgia, serif"
    fontSize: "1.28rem"
    fontWeight: 400
    lineHeight: 1.5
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
  dateline:
    fontFamily: "Literata, 'Iowan Old Style', Georgia, serif"
    fontSize: "1.1875rem"
    fontWeight: 400
    lineHeight: 1.5
    letterSpacing: "0.05em"
    fontFeature: "\"smcp\", \"c2sc\""
  ui:
    fontFamily: "'Hanken Grotesk', ui-sans-serif, system-ui, sans-serif"
    fontSize: "0.9375rem"
    fontWeight: 600
    lineHeight: 1.4
  label:
    fontFamily: "'Hanken Grotesk', ui-sans-serif, system-ui, sans-serif"
    fontSize: "0.75rem"
    fontWeight: 600
    letterSpacing: "0.16em"
  mono:
    fontFamily: "ui-monospace, SFMono-Regular, 'Cascadia Code', Menlo, Consolas, monospace"
    fontSize: "0.875rem"
    fontWeight: 400
    lineHeight: 1.6
rounded:
  xs: "3px"
  sm: "4px"
  bubble: "14px"
  pill: "999px"
  circle: "50%"
spacing:
  step: "1.5rem"
  page-block: "2.625rem"
  edge: "clamp(1.25rem, 6.7vw, 6rem)"
  margin-column: "clamp(11rem, 17.2vw, 15.5rem)"
  gutter: "clamp(2rem, 5vw, 4.5rem)"
  measure: "68ch"
  measure-secondary: "64ch"
  container: "90rem"
components:
  masthead:
    backgroundColor: "{colors.wool}"
    textColor: "{colors.on-red}"
    typography: "{typography.display}"
  nav-link:
    textColor: "{colors.on-red-soft}"
    padding: "0.4rem 0 0.3rem"
  nav-link-active:
    textColor: "{colors.on-red}"
  running-head:
    backgroundColor: "{colors.black}"
    height: "40px"
  running-head-thin:
    backgroundColor: "{colors.black}"
    height: "24px"
  button-primary:
    backgroundColor: "{colors.wool}"
    textColor: "{colors.on-red}"
    typography: "{typography.ui}"
    rounded: "{rounded.pill}"
    padding: "0.7rem 1.4rem"
  button-primary-hover:
    backgroundColor: "{colors.wool-deep}"
  button-on-red:
    backgroundColor: "transparent"
    textColor: "{colors.on-red}"
    rounded: "{rounded.pill}"
    padding: "0.55rem 1.1rem"
  button-on-red-hover:
    backgroundColor: "{colors.wool-deep}"
  button-outline:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.wool}"
    rounded: "{rounded.pill}"
    padding: "0.3rem 0.95rem"
  button-outline-hover:
    backgroundColor: "{colors.wool}"
    textColor: "{colors.on-red}"
  chip-suggestion:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.ink}"
    rounded: "{rounded.pill}"
    padding: "0.5rem 1rem"
  chip-suggestion-hover:
    textColor: "{colors.wool}"
  input-chat:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.ink}"
    rounded: "{rounded.pill}"
    padding: "0.7rem 1.15rem"
  input-search:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.ink}"
    rounded: "0px"
    padding: "0.4rem 0"
  chat-bubble-user:
    backgroundColor: "{colors.wool}"
    textColor: "{colors.on-red}"
    rounded: "{rounded.bubble}"
    padding: "0.7rem 1rem"
  code-block:
    backgroundColor: "{colors.black}"
    textColor: "{colors.code-text}"
    typography: "{typography.mono}"
    rounded: "{rounded.sm}"
    padding: "1.15rem 1.3rem"
  code-inline:
    backgroundColor: "{colors.tint}"
    textColor: "{colors.ink}"
    rounded: "{rounded.sm}"
    padding: "0.08em 0.35em"
  post-entry:
    textColor: "{colors.ink}"
    padding: "1.5rem 0"
  footer:
    backgroundColor: "{colors.black}"
    textColor: "{colors.on-black-soft}"
---

# Design System: hencf.org

## Overview

**Creative North Star: "Traje à Vianesa"**

The site wears the festival costume of Viana do Castelo, the author's hometown. The costume owns the frame and nothing else: a flat red wool masthead carries the page's name, a strip of embroidered apron on black wool runs under it as the running head, and gold filigree marks numbers, rules and section breaks. Inside that frame the reading column is plain white paper, set in a warm book serif at a comfortable measure, so a post reads without distraction once the visitor has seen whose site it is and where it comes from.

Density is low and editorial. Every page sits on the same two-column grid: a margin column for section titles, post numbers, the "In this post" list, search and notes, beside a single reading column. Separation comes from hairline rules and the change of material (red, black, white), never from cards, boxes or shadows. Ornament is concentrated at the frame and at section breaks; the paragraphs themselves are untouched.

The system refuses the category default for a developer blog: a centred grey-on-white column under a thin sticky nav bar, with a grid of post cards. Its frame is cloth and metal, not chrome.

**Key Characteristics:**
- Red wool masthead on every page, with the page title in Gloock and the current nav item underlined in gold.
- An embroidered apron band on black wool as the running head, and a thinner one opening the footer.
- Gold filigree (the Viana heart between fine wire scrolls) opens each post section and stands in for horizontal rules.
- Posts are numbered: "Nº 42" in Gloock gold, in the margin beside the title and beside every list entry.
- Pure white reading ground, Literata at 18px/1.7, 68ch measure.
- Flat: no drop shadows anywhere; depth is a change of material.

## Colors

Three materials, each with its own job: red wool for the frame, black wool for the embroidery and code, white paper for reading, with gold filigree threaded through all three.

### Primary
- **Lavradeira Red Wool** (wool): the masthead ground on every page, the user's own chat bubbles, the primary button, link text on white, focus outlines and the text caret. On white it is a 7.9:1 text colour, so links stay red rather than blue.
- **Shadowed Wool** (wool-deep): hover state for every red surface and link; never a resting colour.

### Secondary
- **Filigree Gold** (gold): ornament and large numerals only. The filigree divider, the short rule under each margin title, table header and "In this post" rules, the blockquote mark, the portrait's outer ring, and post numerals on red (2rem and up, where its 3:1 against wool is enough).
- **Gold Thread on Red** (gold-light): small gold on a dark ground. The slash in the `<hf/>` mark, the current-page nav underline, the dateline separator dot, and link hovers in the footer.
- **Gold Ink** (gold-ink): gold as text on white. List markers, the numbers in the post list, the "In this post" numerals, "Nº" before next and previous titles. It is the only gold allowed at text size on paper (5.3:1).

### Tertiary
- **Embroidery Threads** (thread-red, thread-yellow, thread-green, thread-blue): the satin diamonds and blue-and-white crosses of the apron band. They live in the band artwork, and the syntax colours of code blocks are lightened from the same threads.

### Neutral
- **Black Wool** (black): the running head's ground, code blocks, and the footer.
- **Ash on Black** (on-black-soft): footer text and code punctuation on black wool.
- **White Paper** (paper): the reading ground and the fill of inputs, chips and outline buttons.
- **Ink** (ink): body text and headings on white.
- **Soft Ink** (ink-soft): secondary text set a size down (excerpts, card descriptions, row descriptions, blockquotes, margin notes) and the resting stroke of inputs.
- **Mute** (mute): labels, dates, metadata, placeholders.
- **Hair** (hair): the 1px rules between list entries, rows and table cells, and borders on chips and the share card.
- **Blush Tint** (tint): inline code, the chat's system-prompt and reasoning panels, and its error notice only; never a page ground.
- **On Red** (on-red) and **Soft On Red** (on-red-soft): text on the masthead; the soft one for the dateline, nav links at rest and small captions.
- **Code Text** (code-text): default text inside code blocks.

### Named Rules
**The Costume Frames, The Paper Reads Rule.** Red and black wool belong to the frame: masthead, running head, footer, code blocks and the reader's own chat bubbles. The reading ground is pure white (#FFFFFF), never cream, beige or tint.

**The Three Golds Rule.** Gold changes with its ground. Base gold is ornament and large numerals; gold-light is small gold on red or black; gold-ink is gold as text on white. Base gold never sets text-size type on white (2.6:1).

**The Black Wool Rule.** The embroidery's thread colours appear only on black wool: in the apron band and, lightened, as syntax colours inside code blocks. They never touch the red masthead or the white page.

## Typography

**Display Font:** Gloock (with Iowan Old Style, Georgia, serif)
**Body Font:** Literata (with Iowan Old Style, Georgia, serif)
**Label/UI Font:** Hanken Grotesk (with ui-sans-serif, system-ui, sans-serif)
**Mono:** the platform monospace stack (ui-monospace, SF Mono, Cascadia Code, Menlo, Consolas)

**Character:** Gloock is a high-contrast display serif with a carved, poster-like weight; it names things. Literata is a sturdy book face with optical sizing and a true italic; it does the reading. Hanken Grotesk is a quiet grotesque that handles navigation, labels and buttons, so the serifs never have to. All three are self-hosted woff2 under the OFL.

### Hierarchy
- **Display** (Gloock 400, clamp 2.375rem to 4.625rem, line-height 1.02, -0.012em): the page title in the masthead, on balanced lines, at most 16ch wide.
- **Numeral** (Gloock 400, clamp 2rem to 2.75rem, line-height 1, lining figures): the post number in the masthead margin, in gold.
- **Headline** (Gloock 400, clamp 1.5rem to 1.8125rem, line-height 1.2): section headings inside a post. Margin titles use the same face at 1.625rem.
- **Title** (Gloock 400, 1.375rem, line-height 1.2): sub-sections, work and project names; post-list titles scale from 1.375rem to 1.75rem.
- **Standfirst** (Literata italic 400, 1.28rem, line-height 1.5): the opening line of a post and the masthead lede (1.125rem to 1.3125rem).
- **Body** (Literata 400, 1.125rem, line-height 1.7; 1.0625rem under 560px): the reading column, at a 68ch measure.
- **Body small** (Literata 400, 1rem, line-height 1.6, soft ink): excerpts, descriptions and resume entries, on a shorter 64ch measure.
- **Dateline** (Literata all-small-caps, 1.1875rem, 0.05em): the date and reading time under a title, with a gold-light middle dot; post dates in lists use the same small caps at 1.0625rem.
- **UI** (Hanken Grotesk 500 to 600, 0.8125rem to 0.9375rem): nav, buttons, link rows, metadata, tables.
- **Label** (Hanken Grotesk 600, 0.75rem, 0.16em, uppercase, mute): names a control or a margin list: "In this post", "Search posts", "Try asking", table headers, resume skill groups.

### Named Rules
**The Three Voices Rule.** Gloock names, Literata reads, Hanken Grotesk directs. A heading is never set in Hanken Grotesk and a button is never set in Gloock.

**The One Weight Rule.** Gloock is used at 400 only. Display emphasis comes from size and placement, never from bolding.

**The Margin Label Rule.** Small spaced capitals label a control, a list or a table column. They never sit above a heading as a kicker or category tag.

## Layout

One grid carries every page: a margin column (clamp 11rem to 15.5rem) and a reading column, separated by a gutter (clamp 2rem to 4.5rem), inside an outer edge (clamp 1.25rem to 6rem) and a 90rem container. The masthead uses the same grid, so the post number sits directly above the "In this post" list and the title sits directly above the standfirst. Section titles on the home, uses and resume pages are set in the margin column beside their content, with a 2.5rem gold rule beneath.

Vertical rhythm is a 1.5rem step: page sections are padded 2.625rem top and bottom, and consecutive sections drop their top padding. Body text runs to a 68ch measure; anything set a size down runs to 64ch. Lists of posts, rows and uses items are separated by 1px hair rules, not gaps.

Under 900px the grid collapses to one column and the margin column stacks above the reading column: the post number shrinks to 1.75rem above the title, the portrait shrinks to 5.5rem, and the "In this post" list folds into a closed disclosure with a gold-ink plus/minus. Under 560px body drops to 1.0625rem and two-column rows (projects, uses, resume skills) become single-column.

Print is a first-class layout: the masthead bar, running head, footer, "In this post" list and next/previous navigation are hidden, the masthead becomes black text over a 1.5pt wool rule, resume section titles print in wool, and type steps down to 10.5pt body so the resume saves as a clean PDF.

### Named Rules
**The Margin Column Rule.** Wayfinding lives in the margin column (numbers, section titles, the contents list, search, notes, a single masthead action), and reading lives in the reading column. Nothing is centred.

## Elevation & Depth

The system is flat. Depth comes from changing material, red wool to black wool to white paper, and from hairline rules between items. There are no blurred or offset shadows. The only box-shadows are zero-blur rings: the portrait's double ring (wool, then gold) and the one-pixel wool ring that thickens an input's stroke on focus.

### Shadow Vocabulary
- **Portrait ring** (`box-shadow: 0 0 0 2px var(--wool), 0 0 0 3.5px var(--gold)`): the home masthead portrait, a gold wire around the photo.
- **Focus thicken** (`box-shadow: 0 0 0 1px var(--wool)` on the chat input; `0 1.5px 0 var(--wool)` under the search input): doubles the stroke weight in wool when a field has focus.

### Named Rules
**The Flat Wool Rule.** Surfaces lie flat. If something needs to stand apart, change its material or rule it off with hair; never lift it with a shadow.

## Shapes

Things you press or type into are pills (999px): buttons, suggestion chips, the chat input. Things you read are square or barely softened: code blocks, the share card and inline code at 4px, images at 3px. The search field is a bare 1.5px underline with no box. The reader's own chat bubble is the one asymmetric shape (14px with a 3px tail corner at the lower right). The portrait is a circle. Ornament is drawn, not boxed: the filigree is fine 0.9px gold wire, and gold rules are 1px or 2px.

## Components

### Buttons
Quiet, rounded, and always set in Hanken Grotesk 600.
- **Shape:** full pill (999px).
- **Primary:** wool ground, white text, 0.7rem by 1.4rem padding (chat "Send"). Hover deepens to wool-deep; disabled drops to 55% opacity with a progress cursor.
- **On red:** transparent with a 1.5px border of white at 60%, for an action that sits in the masthead (the resume's "Print or save PDF"). Hover fills with wool-deep and brings the border to full white.
- **Outline:** white ground, 1.5px wool border, wool text, small (0.8125rem, 0.3rem by 0.95rem): the copy buttons on the share page. Hover and the copied state fill with wool.
- **Text button:** wool text with the site's underline treatment and no box ("Start a new chat").
- **Focus:** a 2px wool outline offset 3px; white inside the masthead, gold-light inside the footer.

### Chips
- **Style:** suggestion chips in the chat are white pills with a 1px hair border, ink text in Hanken Grotesk 0.9375rem, 0.5rem by 1rem padding.
- **State:** hover turns border and text wool. They are actions, not filters; there is no selected state.

### Cards / Containers
The system has almost no boxes. Lists of posts, home rows, uses items and work items are open entries separated by a 1px hair rule, with no background or radius. A post entry is a two-column row: a 4.25rem gold-ink "Nº" column and the title in Gloock, small-caps date and soft-ink excerpt. The only bordered container is the unlisted share card: 1px hair border, 4px radius, a hair-ruled header.

### Inputs / Fields
- **Search:** no box. White ground, a 1.5px soft-ink underline, Hanken Grotesk 1rem; focus turns the underline wool and doubles it.
- **Chat input:** a white pill with a 1.5px soft-ink border, Literata 1.0625rem, an italic mute placeholder; focus turns the border wool with a 1px wool ring.

### Navigation
- **Masthead nav:** `<hf/>` mark top left in Hanken Grotesk 700 with a gold-light slash; Home, Blog, Chat, Resume top right in Hanken Grotesk 500 at 0.9375rem, soft white at rest. Hover brings full white and a half-gold underline; the current page is full white with a solid gold-light 1.5px underline. Under 560px the links tighten to 0.875rem with smaller gaps; there is no hamburger.
- **"In this post":** a disclosure in the margin column, labelled in small capitals over a gold rule, listing the post's headings with Gloock gold-ink numerals. It is sticky beside the post on wide screens, marks the section being read in ink 600, and folds above the post on narrow ones.
- **After the post:** a filigree, then the previous and next posts as Gloock titles prefixed with their gold-ink number, then "All posts" and RSS on a hair rule.
- **Footer:** black wool opened by a thin 24px running head; the mark in the margin column, name, town and year, and links in white with gold underlines.

### Masthead (signature)
Red wool, full width, on every page. Below the nav bar it repeats the page grid: the margin column holds one item (the post number, the post count on the blog index, the portrait on the home page, or one masthead action), and the reading column holds the display title, an italic lede where the page has one, and the small-caps dateline.

### Running Head (signature)
A 40px strip of black wool tiled with the apron repeat (48 by 40px): satin diamonds in thread red, yellow and green, a blue-and-white cross, running-stitch edges. It sits directly under every masthead, and a 24px version opens the footer. It is decorative and hidden from assistive technology. On the first page of a visit, and only with no reduced-motion preference, its last third is stitched across once (a clip-path reveal over 0.9s, easing `cubic-bezier(0.16, 1, 0.3, 1)`).

### Filigree Divider (signature)
The Viana heart between twin wire scrolls, 120 by 22px in gold, with 1px gold hairlines running out to both edges. It opens every section heading inside a post, replaces the horizontal rule, and separates the post from what follows.

### Code Blocks
Black wool, code-text, 4px radius, 1.15rem by 1.3rem padding, 0.875rem mono at line-height 1.6, a gold-on-black scrollbar, and wool selection. Syntax colours are lightened from the embroidery: yellow keywords, green strings, blue functions, red numbers and variables, gold-light constants, italic ash comments.

### Chat
The reader's message is a wool bubble aligned right; the assistant's answer is unboxed Literata on paper, closed with a hair rule. While a reply is on its way, an italic mute "Thinking" breathes at 1.6s (only without a reduced-motion preference); once Claude's reasoning summary streams in, it opens under a breathing "Thinking" summary in a tint panel of italic Literata (0.875rem, ink-soft, 12rem tall at most) and folds shut as "Reasoning" when the reply lands. A reply with no reasoning shows no panel. Each lookup the assistant made is a Hanken Grotesk 0.875rem mute line marked with a small gold-wire diamond ("Searched the blog for “…”", "Read <post link>"). A turn that only looked things up has no bubble of its own. Failures and the hourly limit are a tint notice with a hair border and a mail link, announced as an alert.

## Do's and Don'ts

### Do:
- **Do** keep the reading ground pure white (#FFFFFF) under every post, list and page body.
- **Do** open every page with the red wool masthead and the embroidered running head directly beneath it.
- **Do** number posts as "Nº" plus the number in Gloock: base gold on red at 2rem and up, gold-ink on white.
- **Do** use the filigree divider to open post sections and in place of horizontal rules.
- **Do** put wayfinding (numbers, section titles, contents, search, notes) in the margin column, and keep the reading column at 68ch (64ch for text set a size down).
- **Do** separate list items with a 1px hair rule rather than boxes or gaps.
- **Do** make links wool with a 1px underline at 40% opacity that goes solid on hover.
- **Do** keep focus visible: a 2px outline offset 3px, wool on paper, white on red, gold-light on black.
- **Do** keep the resume printable: hide the frame in print and let the masthead collapse to black text over a wool rule.

### Don't:
- **Don't** set a cream, beige or tinted page ground; tint is for inline code only.
- **Don't** use the embroidery thread colours on the red masthead or the white page; they live on black wool.
- **Don't** set text-size gold on white in base gold; use gold-ink.
- **Don't** add drop shadows, lifted cards or a card grid; change material or rule it off with hair.
- **Don't** bold Gloock or set headings in Hanken Grotesk.
- **Don't** put small spaced capitals above a heading as a kicker or category tag.
- **Don't** add a second authored animation; the running head's stitch is the one moment. State changes are short colour transitions (0.15s to 0.2s), and the chat's breathing "Thinking" is a status signal, not decoration.
- **Don't** fall back to a centred grey column under a thin sticky nav bar.
