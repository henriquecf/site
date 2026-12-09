require "test_helper"

# The velvet masthead every page shares: the Viana heart pendant, the mark and
# nav, and on posts the "In this post" list beside the reading column.
class MastheadTest < ActionDispatch::IntegrationTest
  setup do
    @post = posts(:rails_ai_post)
    @post.update!(body: "Intro.\n\n## First part\n\nOne.\n\n## Second part\n\nTwo.")
  end

  test "a post's heart holds its number, and the dateline says it in text" do
    get post_path(slug: @post.slug)

    assert_response :success
    assert_select "header.mast svg.pendant[aria-hidden=true]" do
      assert_select "text.pendant-numeral", @post.number.to_s
    end
    assert_select ".dateline .visually-hidden", "Number #{@post.number},"
    assert_select ".dateline", /Henrique Cardoso de Faria/
    assert_select ".nav-links a[aria-current=true]", "Blog"
  end

  test "pages without a number hang the hf monogram" do
    get root_path

    assert_select "svg.pendant text.pendant-numeral.pendant-monogram", "hf"
    assert_select ".nav-links a[aria-current=page]", "Home"
  end

  test "the blog's post count moves into its dateline" do
    get blog_path

    assert_select ".mast .dateline", /\d+ posts/
    assert_select ".numeral", count: 0
  end

  test "the In this post list links each section, unnumbered, and works without JavaScript" do
    get post_path(slug: @post.slug)

    assert_select "details.toc[data-controller=toc] summary", "In this post"
    assert_select "details.toc a[href='#first-part']", "First part"
    assert_select "details.toc a[href='#second-part']", "Second part"
    assert_select ".toc-n", count: 0
  end

  test "the layout preloads the display face and colours the browser chrome velvet" do
    get root_path

    assert_select "link[rel=preload][href*='bodoni-moda-italic']"
    assert_select "link[rel=preload][href*='gloock']", count: 0
    assert_select "meta[name=theme-color][content='#141010']"
  end

  test "the resume's print button sits on the velvet" do
    get resume_path

    assert_select ".mast button.resume-print", "Print or save PDF"
  end

  test "the resume's contact line keeps each part whole, so phones can stack them" do
    get resume_path

    assert_select ".resume-meta > .nowrap", count: 5
    assert_select ".resume-meta > .nowrap a[href^='mailto:']"
    assert_select ".resume-meta .meta-sep[aria-hidden=true]", count: 4
  end
end
