require "test_helper"

# /resume reads config/profile.yml; the chat's prompt (app/content/llms_base.txt)
# tells the same career, so the two must agree.
class ResumeTest < ActionDispatch::IntegrationTest
  test "the career runs BSPK, Vic.ai, then BSPK again, with each stint dated" do
    get resume_path

    assert_response :success
    assert_select ".resume-entry h3", "Principal Engineer · BSPK"
    assert_select ".resume-entry h3", "Senior Software Engineer, Elixir · Vic.ai"
    assert_select ".resume-entry h3", "Senior Software Engineer · BSPK"
    assert_select ".resume-entry-dates", /2023-07\s+–\s+present/
    assert_select ".resume-entry-dates", /2022-07\s+–\s+2023-07/
    assert_select ".resume-entry-dates", /2020-08\s+–\s+2022-06/

    prompt = File.read(Rails.root.join("app/content/llms_base.txt"))
    [ "BSPK — Principal Engineer (Jul 2023 – Present",
      "Vic.ai — Senior Software Engineer, Elixir (Jul 2022 – Jul 2023)",
      "BSPK — Senior Software Engineer (Aug 2020 – Jun 2022)" ].each do |line|
      assert_includes prompt, line
    end
  end

  test "the degree is Software Engineering, as the chat says" do
    get resume_path

    assert_select ".resume-entry-compact p", /Software Engineering/
    assert_includes File.read(Rails.root.join("app/content/llms_base.txt")), "Software Engineering"
  end

  test "the fallback sitemap lists the resume page" do
    xml = ApplicationController.render(template: "sitemaps/show", formats: :xml, assigns: { posts: Post.published })

    assert_includes xml, "/resume</loc>"
  end
end
