#!/usr/bin/env ruby
# Usage: newpost "the post title"
# Creates _posts/YYYY-MM-DD-<title>.md with the front matter every post needs.

unless ARGV[0]
  puts 'Usage: newpost "the post title"'
  exit 1
end

title = ARGV[0].strip
# 与 _config.yml 的 timezone 一致：按站点时区取日期，
# 避免本地日期对站点来说还在“未来”、文章被 Jekyll 隐藏。
ENV['TZ'] = 'America/New_York'
date_prefix = Time.now.strftime('%Y-%m-%d')
postname = title.downcase.gsub(/\s+/, '-').gsub(%r{[/\\:?*<>"|]}, '')
post = "./_posts/#{date_prefix}-#{postname}.md"

header = <<-END
---
layout: post
title: "#{title.gsub('"', '\\"')}"
categories:
tags:
description:
---

END

File.write(post, header)

# "open" only exists on macOS; fall back to the Linux and Windows equivalents.
case RUBY_PLATFORM
when /darwin/
  system('open', post)
when /mswin|mingw|cygwin/
  system('cmd', '/c', 'start', '', post)
else
  system('xdg-open', post) || puts("Created #{post}")
end
