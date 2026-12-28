# Usage: ruby _tools/tg_import.rb "<ChatExport dir>" [--last N]
# Parses Telegram Desktop HTML export into _data/telegram.json, copies photos and MP4 videos to assets/tg/.
# Existing "en"/"fr" translations in telegram.json are kept across re-imports.
require "nokogiri"
require "json"
require "fileutils"
require "time"

export = ARGV[0] or abort "usage: tg_import.rb <ChatExport dir> [--last N]"
last = ARGV.include?("--last") ? ARGV[ARGV.index("--last") + 1].to_i : nil
root = File.expand_path("..", __dir__)
out_json = File.join(root, "_data/telegram.json")
out_media = File.join(root, "assets/tg")

files = Dir[File.join(export, "messages*.html")].sort_by { |f| f[/messages(\d*)/, 1].to_i }
posts = []
skipped = Hash.new(0)
files.each do |file|
  doc = Nokogiri::HTML(File.read(file))
  skipped["service"] += doc.css(".message.service").size
  doc.css(".message.default").each do |m|
    id = m["id"].delete_prefix("message").to_i
    time = Time.strptime(m.at_css(".date.details")["title"], "%d.%m.%Y %H:%M:%S UTC%z")
    photos = m.css('a[href^="photos/"], a[href^="video_files/"][href$=".mp4"]').map { |a| a["href"] }
    m.css(".media_wrap").each do |wrap|
      next if wrap.at_css('a[href^="photos/"], a[href^="video_files/"][href$=".mp4"]')
      type = wrap.css("[class]").flat_map { |el| el["class"].split }.grep(/^media_/).first
      type = "sticker" if wrap.at_css('a[href^="stickers/"]')
      skipped[type || "other"] += 1
    end
    text = m.at_css(".body > .text")
    if text
      text.css('a[href^="stickers/"]').each { |a| a.replace(a.text) }
      text.css('a[onclick^="return GoToMessage"]').each { |a| a["href"] = "#tg-#{a['onclick'][/\d+/]}"; a.remove_attribute("onclick") }
    end
    reply = m.at_css(".reply_to a")&.[]("href")&.[](/\d+$/)

    # ponytail: album = joined, captionless media posted at the same second; the export has no album id
    prev = posts.last
    if m["class"].include?("joined") && !text && prev && prev["time"] == time.iso8601
      prev["photos"].concat(photos)
      next
    end
    posts << { "id" => id, "time" => time.iso8601, "text" => text&.inner_html&.strip,
               "photos" => photos, "reply_to" => reply&.to_i }
  end
end

posts.reject! { |p| p["text"].nil? && p["photos"].empty? }
puts "Skipped: #{skipped.sort.to_h}"
posts = posts.last(last) if last

FileUtils.mkdir_p([out_media, File.dirname(out_json)])
posts.each do |p|
  p["photos"].map! do |src|
    name = File.basename(src)
    FileUtils.cp(File.join(export, src), File.join(out_media, name))
    "/assets/tg/#{name}"
  end
end
old = File.exist?(out_json) ? JSON.parse(File.read(out_json)).to_h { |p| [p["id"], p] } : {}
posts.each { |p| %w[en fr].each { |l| p[l] = old.dig(p["id"], l) if old.dig(p["id"], l) } }
File.write(out_json, JSON.pretty_generate(posts.reverse))
puts "#{posts.size} posts -> #{out_json}"

# GitHub Pages' paginator only supports site.posts. Generate the feed routes
# during import and let Liquid read the latest translations at build time.
limit = 100
pages = (posts.size.to_f / limit).ceil
directory = File.join(root, "_pages")
routes = (1..pages).map do |number|
  suffix = number == 1 ? "" : "page#{number}/"
  path = File.join(directory, number == 1 ? "tg.md" : "tg-page#{number}.md")
  File.write(path, <<~PAGE)
    ---
    layout: default
    title: Телеграм
    permalink: /tg/#{suffix}
    tg_page: #{number}
    tg_pages: #{pages}
    tg_offset: #{(number - 1) * limit}
    tg_limit: #{limit}
    ---
    {% include tg-feed.html %}
  PAGE
  path
end
Dir[File.join(directory, "tg-page*.md")].each do |path|
  File.delete(path) if !routes.include?(path) && File.read(path).include?("{% include tg-feed.html %}")
end
