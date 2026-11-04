# An image uploaded through the publishing API for use in posts. The record
# exists to own the attachment, so its blob is never left "unattached".
class Upload < ApplicationRecord
  CONTENT_TYPES = %w[ image/png image/jpeg image/webp image/gif ].freeze
  MAX_SIZE = 5.megabytes

  has_one_attached :file

  validate :file_is_an_allowed_image

  # Builds an attachable whose content type comes from the bytes alone, so an
  # SVG named photo.png, or sent as image/png, is still treated as an SVG.
  def self.attachable(io, filename:)
    content_type = Marcel::MimeType.for(io)
    io.rewind
    { io: io, filename: filename, content_type: content_type, identify: false }
  end

  private

  def file_is_an_allowed_image
    if !file.attached?
      errors.add(:file, :blank)
    elsif CONTENT_TYPES.exclude?(file.content_type)
      errors.add(:file, "must be a PNG, JPEG, WebP or GIF image")
    elsif file.byte_size > MAX_SIZE
      errors.add(:file, "must be 5 MB or smaller")
    end
  end
end
