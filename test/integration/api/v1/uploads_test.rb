require "test_helper"

class UploadsApiTest < ActionDispatch::IntegrationTest
  include PostsApiTestHelper

  test "uploads a multipart file and serves it at the returned URL" do
    assert_difference -> { ActiveStorage::Blob.count } do
      post api_v1_uploads_path, params: { file: fixture_file_upload("pixel.png", "image/png") }, headers: api_headers
    end

    assert_response :created
    body = response.parsed_body
    assert_equal "pixel.png", body["filename"]
    assert_equal "image/png", body["content_type"]
    assert_equal file_fixture("pixel.png").size, body["byte_size"]
    assert_match %r{\Ahttp://www.example.com/rails/active_storage/blobs/proxy/.+/pixel\.png\z}, body["url"]
    assert_equal "![pixel](#{body["url"]})", body["markdown"]

    get body["url"]
    assert_response :success
    assert_equal "image/png", response.media_type
    assert_equal file_fixture("pixel.png").binread, response.body
  end

  test "uploads base64 JSON, for agents that can't do multipart" do
    post api_v1_uploads_path, params: base64_params("pixel.jpg", "image/jpeg"), headers: api_headers, as: :json

    assert_response :created
    assert_equal "image/jpeg", response.parsed_body["content_type"]

    get response.parsed_body["url"]
    assert_equal file_fixture("pixel.jpg").binread, response.body
  end

  test "accepts base64 data URIs" do
    params = base64_params("pixel.gif", "image/gif")
    params[:data] = "data:image/gif;base64,#{params[:data]}"

    post api_v1_uploads_path, params: params, headers: api_headers, as: :json

    assert_response :created
    assert_equal "image/gif", response.parsed_body["content_type"]
  end

  test "accepts PNG, JPEG, WebP and GIF" do
    { "pixel.png" => "image/png", "pixel.jpg" => "image/jpeg", "pixel.webp" => "image/webp", "pixel.gif" => "image/gif" }.each do |name, type|
      post api_v1_uploads_path, params: { file: fixture_file_upload(name, type) }, headers: api_headers

      assert_response :created, "expected #{name} to be accepted"
      assert_equal type, response.parsed_body["content_type"]
    end
  end

  test "rejects SVG" do
    assert_no_difference -> { ActiveStorage::Blob.count } do
      post api_v1_uploads_path, params: { file: fixture_file_upload("script.svg", "image/svg+xml") }, headers: api_headers
    end

    assert_response :unprocessable_content
    assert_equal [ "File must be a PNG, JPEG, WebP or GIF image" ], response.parsed_body["errors"]
  end

  test "judges the type by the bytes, not the name or declared type" do
    post api_v1_uploads_path, params: { file: fixture_file_upload("script.svg", "image/png") }, headers: api_headers
    assert_response :unprocessable_content

    params = base64_params("script.svg", "image/png").merge(filename: "innocent.png")
    post api_v1_uploads_path, params: params, headers: api_headers, as: :json
    assert_response :unprocessable_content

    post api_v1_uploads_path, params: { filename: "noise.png", content_type: "image/png", data: Base64.strict_encode64("not an image") },
      headers: api_headers, as: :json
    assert_response :unprocessable_content
  end

  test "rejects files over 5 MB" do
    png_header = file_fixture("pixel.png").binread.first(64)
    too_big = Rack::Test::UploadedFile.new(StringIO.new(png_header + ("\0" * 5.megabytes)), "image/png", original_filename: "huge.png")

    assert_no_difference -> { ActiveStorage::Blob.count } do
      post api_v1_uploads_path, params: { file: too_big }, headers: api_headers
    end

    assert_response :unprocessable_content
    assert_equal [ "File must be 5 MB or smaller" ], response.parsed_body["errors"]
  end

  test "422s without a file" do
    post api_v1_uploads_path, params: {}, headers: api_headers, as: :json

    assert_response :unprocessable_content
    assert_equal [ "File can't be blank" ], response.parsed_body["errors"]
  end

  test "requires the token" do
    post api_v1_uploads_path, params: { file: fixture_file_upload("pixel.png", "image/png") }

    assert_response :unauthorized
  end

  private

  def base64_params(fixture, content_type)
    { filename: fixture, content_type: content_type, data: Base64.strict_encode64(file_fixture(fixture).binread) }
  end
end
