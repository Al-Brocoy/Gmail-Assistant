require_relative "auth"

gmail = gmail_service

result = gmail.list_user_messages("me", q: "is:unread newer_than:20d", max_results: 10)

(result.messages || []).each do |m|
  msg = gmail.get_user_message("me", m.id, format: "full")
  headers = msg.payload.headers.to_h { |h| [h.name, h.value] }
  puts "#{headers['From']} | #{headers['Subject']}"
  puts ""
  puts msg.snippet
  puts "------------------------"
end