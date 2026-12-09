# OG card assets

Read by `app/models/og_image_generator.rb` when it draws a post's social card.

- `BodoniModa-DisplayItalic.ttf` and `BodoniModa-DisplayMedium.ttf`: Bodoni Moda by The Bodoni Moda Project Authors, SIL Open Font License 1.1 (`BodoniModa-OFL.txt`). Static instances of the variable font (the title's italic at weight 500, optical size 16; the numeral's roman at weight 500, optical size 24: small optical sizes keep the hairlines on a card seen as a thumbnail), cut with fontTools' instancer and renamed "Bodoni Moda Display" so fontconfig can't confuse them with a system copy. TTFs because fontconfig on the server can't read the woff2 the site serves.
- `Literata-Byline.ttf`: Literata by The Literata Project Authors, SIL Open Font License 1.1 (`Literata-OFL.txt`). A static instance (semibold 600 at optical size 12), cut to Latin-1 with pyftsubset and renamed "Literata Byline", for the card's tracked-capitals byline.
- `pendant.png`: the Viana heart on its chain with its festoon, rendered from `app/views/shared/_pendant.html.erb` (the numeral removed, `currentColor` set to `#C8A13A`) at 540px wide with libvips. The generator sets the post's number inside it.
- `cord-tile.png`: one 56×24 repeat of the twisted gold cord, rendered from `app/assets/images/cord.svg` with libvips: `vips copy app/assets/images/cord.svg lib/og_image/cord-tile.png`.

Both PNGs are pre-rendered because Active Storage blocks libvips' untrusted loaders at boot, the SVG one among them. Re-render them when the SVGs change.
