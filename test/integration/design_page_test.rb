require "test_helper"

# /design: why the site wears black velvet and a heart made of circuits.
class DesignPageTest < ActionDispatch::IntegrationTest
  test "the design page tells its story in six sections" do
    get design_path

    assert_response :success
    assert_select ".mast h1", "About this design"
    assert_select ".mast .mast-lede", /black velvet, with a heart made of circuits/
    [ "Made in Viana", "It tried on a few outfits", "The necklace had to go",
      "The heart of code", "The rest of the kit", "Who designed it" ].each do |title|
      assert_select "h2.margin-title", title
    end
    assert_select "ul li", /Bodoni Moda italic/
  end

  test "EuRuKo links to its 2025 site, and the heart carries hf" do
    get design_path

    assert_select "a[href='https://2025.euruko.org'][rel=noopener]", "EuRuKo"
    assert_select "svg.heart-board text.heart-label", "hf"
    assert_select ".nav-links a[aria-current]", count: 0
  end

  test "the story keeps to the reading measure" do
    get design_path

    assert_select ".page > .prose", count: 6
    assert_select ".page > .prose:not(.page-main)", count: 0
  end

  test "the footer links the design page next to Uses" do
    [ root_path, design_path ].each do |path|
      get path

      assert_select ".foot-links a[href='/uses'] + a[href='/design']", "This design"
    end
  end

  test "the fallback sitemap lists the design page" do
    xml = ApplicationController.render(template: "sitemaps/show", formats: :xml, assigns: { posts: Post.published })

    assert_includes xml, "/design</loc>"
  end
end
