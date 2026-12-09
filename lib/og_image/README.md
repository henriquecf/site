# OG card assets

Read by `app/models/og_image_generator.rb` when it draws a post's social card.

- `Gloock-Regular.ttf`: Gloock by The Gloock Project Authors, SIL Open Font License 1.1 (`Gloock-OFL.txt`). A TTF because fontconfig on the server can't read the woff2 the site serves.
- `apron-tile.png`: one 48×40 repeat of the embroidered running head, rendered from `app/assets/images/apron.svg` (hand-authored for this site) with libvips: `ruby -rvips -e 'Vips::Image.svgload("app/assets/images/apron.svg").pngsave("lib/og_image/apron-tile.png")'`. Pre-rendered because Active Storage blocks libvips' untrusted loaders at boot, the SVG one among them. Re-render it when the SVG changes.
