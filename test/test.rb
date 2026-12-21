require_relative "../lib/auth.rb"


aldini_gmail = gmail_service("alice")

puts aldini_gmail.get_user_profile("me").email_address

almvrck_gmail = gmail_service("almvrck")

puts almvrck_gmail.get_user_profile("me").email_address