require "test_helper"

class SitemapRefresherTest < ActiveSupport::TestCase
  test "the generated static sitemap lists the pages and published posts" do
    Dir.mktmpdir do |dir|
      capture_io { SitemapRefresher.new(dir: dir).generate_all }
      xml = File.read(File.join(dir, "site", "static.xml"))

      [ "", "/blog", "/uses", "/design", "/resume" ].each do |path|
        assert_includes xml, "<loc>https://hencf.org#{path}</loc>"
      end
      assert_includes xml, "/blog/#{posts(:rails_ai_post).slug}</loc>"
      assert File.exist?(File.join(dir, "site", "sitemap.xml"))
    end
  end
end
