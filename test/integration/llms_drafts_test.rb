require "test_helper"

class LlmsDraftsTest < ActionDispatch::IntegrationTest
  test "llms.txt and llms-full.txt leave drafts out" do
    draft = posts(:unpublished_post)

    get "/llms.txt"
    assert_response :success
    assert_not_includes response.body, draft.title

    get "/llms-full.txt"
    assert_response :success
    assert_not_includes response.body, draft.title
  end
end
