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

<!-- impeccable:design-map -->
Name: hencf.org
Colors: primary: gold #C8A13A; secondary: garnet #7A1520; neutral: velvet #141010; primary: gold-pale #E8CF8A; primary: gold-ink #8A6512; secondary: garnet-deep #5A0E17; neutral: on-velvet #FFFFFF (+8 more in the sidecar)
Fonts: Bodoni Moda (display, display-medium, display-long, headline, margin-title, entry-title, title, numeral); Literata (lede, standfirst, body, body-small, capitals, nav); Hanken Grotesk (ui, label); ui-monospace (mono)
Spacing: step 1.5rem, edge clamp(1.25rem, 6.7vw, 6rem), margin-column clamp(11rem, 25vw, 22.5rem), gutter clamp(2rem, 7vw, 6.25rem), measure 68ch, container 90rem
Radius: focus 2px, sm 3px, md 4px, bubble 14px, pill 999px
North Star: "Ouro de Viana"
Rules:
- The Drawn Gold Rule. Gold is a stroke, a ring or a small filled shape (pad, granule) in one flat color.
- The White Page Rule. The reading ground is pure white (#FFFFFF).
- The Garnet Acts Rule. On white, garnet is the only color for links, buttons and "you are here".
- The Serif Capitals Rule. Navigation, datelines and the contents heading are tracked Literata capitals, not sans.
- The Italic Title Rule. Titles that name a page or a post are set in Bodoni Moda italic.
- The Material, Not Shadow Rule. To set something apart, change its material (velvet ground, hair rule, gold trace), never lift it with a shadow or blur.
Don't:
- Don't use gold gradients, glows, metallic sheens, glass or backdrop blur.
- Don't use a cream or tinted reading background; the reading ground is #FFFFFF.
- Don't set gold (#C8A13A) as text on white; use gold ink or garnet.
- Don't add drop shadows to cards, buttons or images.
- Don't color links or buttons on white in anything but garnet.
- Don't set prose or headings in Hanken Grotesk.
- Don't put small spaced-capital labels above headings as kickers; labels live in the margin or on controls.
Do:
- Do fill the masthead and footer with velvet (#141010) plus the 256px velvet-pile tile, and close the velvet with the twisted gold cord.
- Do draw gold as 1 to 2.2px traces with 45° chamfered corners, via rings, small pads and granules, in the single gold token.
- Do use pale gold for any small text on velvet and gold ink for gold-colored text on white.
- (+6 more)
Full: .impeccable/design-full.md (read a section when you need its detail)
