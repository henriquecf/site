# bin/rails runner script/export_heart.rb OUT.svg WIDTH, then: vips copy OUT.svg lib/og_image/heart.png
# The circuit heart for the OG card: shared/_heart without its label or pulse,
# with the stylesheet's fills inlined and currentColor set to gold.
out, width = ARGV[0], ARGV[1].to_i
svg = ApplicationController.render(partial: "shared/heart", locals: { numeral: nil })
svg = svg.gsub(/<!-- (BEGIN|END) .*? -->\n?/, "")
svg = svg.sub(%r{<text class="heart-label.*?</text>\s*}m, "").sub(%r{<path class="heart-pulse"[^>]*/>\s*}, "")
svg = svg.gsub("currentColor", "#C8A13A")
height = (width * HeartHelper::VIEW_H.fdiv(HeartHelper::VIEW_W)).round
style = "<style>.via,.heart-chip{fill:#141010}.dot,.pad{fill:#C8A13A}</style>"
svg = svg.sub('<svg class="heart-board"', %(<svg xmlns="http://www.w3.org/2000/svg" width="#{width}" height="#{height}" class="heart-board"))
svg = svg.sub(/(<svg[^>]*>)/) { "#{$1}#{style}" }
File.write(out, svg)
puts out
