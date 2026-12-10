require "test_helper"

class OgImageGeneratorTest < ActiveSupport::TestCase
  setup do
    @post = posts(:rails_ai_post)
  end

  teardown do
    Dir[OgImageGenerator::OUTPUT_DIR.join("#{@post.slug}-*.png")].each { |f| File.delete(f) }
  end

  test "renders a 1200x630 card and returns its public URL" do
    skip_in_forked_worker_on_macos

    url = OgImageGenerator.call(@post)
    path = OgImageGenerator::OUTPUT_DIR.join(File.basename(url))

    assert url.start_with?("https://hencf.org/og/#{@post.slug}-")
    image = Vips::Image.new_from_file(path.to_s)
    assert_equal [ 1200, 630 ], [ image.width, image.height ]
  end

  test "a very long title shrinks, then shortens, but never runs into the byline" do
    skip_in_forked_worker_on_macos
    @post.title = ([ "An extraordinarily long title about agents and guardrails" ] * 6).join(", ")
    generator = OgImageGenerator.new(@post)
    room = generator.send(:title_room)

    assert_operator generator.send(:title_text, room).height, :<=, room
  end

  # Social sites cache a card by its URL, so a new look needs a new URL.
  test "the URL changes with the card's style, not only with the title" do
    title_only = "#{@post.slug}-#{Digest::MD5.hexdigest(@post.title)[0, 8]}.png"

    refute_equal title_only, OgImageGenerator.new(@post).send(:filename)
  end

  # The card draws the post's number, which moves when an older post is
  # backdated in or unpublished.
  test "the URL changes when the post's number does" do
    before = OgImageGenerator.new(@post).send(:filename)
    Post.create!(title: "Earlier", body: "Body.", published_at: @post.published_at - 1.day)

    refute_equal before, OgImageGenerator.new(Post.find(@post.id)).send(:filename)
  end

  test "clearing old cards leaves posts whose slug starts with this one alone" do
    FileUtils.mkdir_p(OgImageGenerator::OUTPUT_DIR)
    mine = OgImageGenerator::OUTPUT_DIR.join("#{@post.slug}-0123abcd.png")
    theirs = OgImageGenerator::OUTPUT_DIR.join("#{@post.slug}-part-2-0123abcd.png")
    [ mine, theirs ].each { |path| FileUtils.touch(path) }

    OgImageGenerator.new(@post).send(:cleanup_stale_images)

    refute File.exist?(mine)
    assert File.exist?(theirs)
  ensure
    FileUtils.rm_f(theirs)
  end

  private

  # libvips draws text with CoreText on macOS, which won't start in a process
  # forked from a threaded one. Run this file alone there; CI runs it on Linux.
  def skip_in_forked_worker_on_macos
    if RUBY_PLATFORM.include?("darwin") && ActiveSupport::TestCase.parallel_worker_id
      skip "CoreText can't start in a forked test worker on macOS"
    end
  end
end
