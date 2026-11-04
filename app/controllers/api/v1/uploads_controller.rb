class Api::V1::UploadsController < Api::V1::BaseController
  wrap_parameters false

  def create
    upload = Upload.new(file: attachable)

    if upload.save
      url = rails_storage_proxy_url(upload.file)

      render json: {
        url: url,
        markdown: "![#{upload.file.filename.base}](#{url})",
        filename: upload.file.filename.to_s,
        content_type: upload.file.content_type,
        byte_size: upload.file.byte_size
      }, status: :created
    else
      render_errors upload
    end
  end

  private

  # Multipart `file`, or JSON `{ filename, content_type, data }` with base64
  # data (a data: URI works too). The declared content_type is ignored: Upload
  # reads the type from the bytes.
  def attachable
    if params[:file].respond_to?(:read)
      Upload.attachable(params[:file], filename: params[:file].original_filename)
    elsif params[:data].present?
      data = Base64.decode64(params[:data].to_s.sub(/\Adata:[^,]*,/, ""))
      Upload.attachable(StringIO.new(data), filename: params[:filename].to_s.presence || "image")
    end
  end
end
