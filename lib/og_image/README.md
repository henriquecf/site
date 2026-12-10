# OG card assets

Read by `app/models/og_image_generator.rb` when it draws a post's social card.

- `BodoniModa-DisplayItalic.ttf`: Bodoni Moda by The Bodoni Moda Project Authors, SIL Open Font License 1.1 (`BodoniModa-OFL.txt`). A static instance of the variable font (the title's italic at weight 500, optical size 16: a small optical size keeps the hairlines on a card seen as a thumbnail), cut with fontTools' instancer and renamed "Bodoni Moda Display" so fontconfig can't confuse it with a system copy. TTFs because fontconfig on the server can't read the woff2 the site serves.
- `HankenGrotesk-Label.ttf`: Hanken Grotesk by The Hanken Grotesk Project Authors, SIL Open Font License 1.1 (`HankenGrotesk-OFL.txt`). A static instance (semibold 600) cut to the digits and "hf" with fontTools and renamed "Hanken Label", for the label on the heart's chip.
- `Literata-Byline.ttf`: Literata by The Literata Project Authors, SIL Open Font License 1.1 (`Literata-OFL.txt`). A static instance (semibold 600 at optical size 12), cut to Latin-1 with pyftsubset and renamed "Literata Byline", for the card's tracked-capitals byline.
- `heart.png`: the circuit heart, rendered from `app/views/shared/_heart.html.erb` at 440px wide by `script/export_heart.rb` and libvips (`bin/rails runner script/export_heart.rb tmp/heart.svg 440 && vips copy tmp/heart.svg lib/og_image/heart.png`): the chip's label and the pulse path removed, `currentColor` set to `#C8A13A`, and the stylesheet's fills inlined (vias and chip `#141010`, dots and pads gold). The generator sets the post's number on the chip. Re-render it whenever `HeartHelper`'s seed or geometry changes, or the cards and the site will show different boards, and bump `STYLE` in the generator so cached cards are redrawn.
- `cord-tile.png`: one 56×24 repeat of the twisted gold cord, rendered from `app/assets/images/cord.svg` with libvips: `vips copy app/assets/images/cord.svg lib/og_image/cord-tile.png`.

Both PNGs are pre-rendered because Active Storage blocks libvips' untrusted loaders at boot, the SVG one among them. Re-render them when the SVGs change.
