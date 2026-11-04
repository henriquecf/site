require "test_helper"

# Images only come in through the token-protected /api/v1/uploads. Active
# Storage's own write routes (direct uploads, disk PUTs) would let anyone store
# files on the volume that also holds the SQLite databases, so they're refused.
class ActiveStorageRoutesTest < ActionDispatch::IntegrationTest
  test "refuses direct uploads" do
    post "/rails/active_storage/direct_uploads", params: {
      blob: { filename: "x.png", byte_size: 10, checksum: "abc", content_type: "image/png" }
    }, as: :json

    assert_response :forbidden
  end

  test "refuses writes to the disk service" do
    put "/rails/active_storage/disk/some-token", params: "bytes", headers: { "Content-Type" => "image/png" }

    assert_response :forbidden
  end
end
