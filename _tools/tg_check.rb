# Usage: ruby _tools/tg_check.rb [--todo N]
# Validates en/fr translations in _data/telegram.json; exits 1 if any post fails.
# --todo N prints the ids of the next N posts that are missing or failing (oldest first).
require "json"

posts = JSON.parse(File.read(File.expand_path("../_data/telegram.json", __dir__)))
tags = ->(html) { html.to_s.scan(%r{</?([a-z0-9]+)}i).flatten.map(&:downcase) }
hrefs = ->(html) { html.to_s.scan(/href\s*=\s*"([^"]*)"/).flatten }
plain = ->(html) { html.to_s.gsub(/<[^>]+>/, "").gsub(/&[a-z#0-9]+;/i, "x") }

problems = {}
posts.each do |p|
  next unless p["text"]
  ru = plain.(p["text"])
  %w[en fr].each do |lang|
    tr = p[lang]
    errs = []
    if tr.to_s.strip.empty?
      errs << "missing"
    else
      errs << "tags differ" if tags.(tr) != tags.(p["text"])
      errs << "links differ" if hrefs.(tr) != hrefs.(p["text"])
      ratio = plain.(tr).size.to_f / [ru.size, 1].max
      # ponytail: length ratio catches summarizing/truncation; only meaningful on longer posts
      errs << format("length ratio %.2f", ratio) if ru.size > 200 && !(0.6..1.8).cover?(ratio)
      letters = plain.(tr).scan(/\p{L}/)
      cyr = letters.count { |c| c.match?(/\p{Cyrillic}/) }
      errs << "untranslated Cyrillic" if letters.size > 20 && cyr > letters.size * 0.15
    end
    (problems[p["id"]] ||= []) << "#{lang}: #{errs.join(', ')}" unless errs.empty?
  end
end

if (i = ARGV.index("--todo"))
  puts problems.keys.sort.first(ARGV[i + 1].to_i).join(" ")
  exit
end

total = posts.count { |p| p["text"] }
problems.sort.each { |id, errs| puts "#{id}: #{errs.join('; ')}" }
puts "#{total - problems.size}/#{total} posts translated and valid"
exit(problems.empty? ? 0 : 1)
