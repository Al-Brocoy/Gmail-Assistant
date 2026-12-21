require "google/apis/gmail_v1"
require "googleauth"
require "googleauth/stores/file_token_store"
require "socket"
require "uri"

CREDENTIALS_PATH = "credentials.json"
TOKEN_PATH = "token.yml"
SCOPE = Google::Apis::GmailV1::AUTH_GMAIL_MODIFY
REDIRECT_BASE = "http://localhost:8080"


def wait_for_code
  server = TCPServer.new("localhost", 8080)
  loop do
    socket       = server.accept
    request_line = socket.gets
    query        = request_line && URI(request_line.split[1]).query
    params       = query ? URI.decode_www_form(query).to_h : {}

    if params["code"]
      socket.print "HTTP/1.1 200 OK\r\nContent-Type: text/plain\r\n\r\nDone! Return to your terminal."
      socket.close
      return params["code"]
    end

    socket.print "HTTP/1.1 404 Not Found\r\n\r\n" # ignore favicon / blank requests
    socket.close
  end
ensure
  server&.close # always frees port 8080, even on errors
end

def authorize(user_id="default")
  client_id = Google::Auth::ClientId.from_file(CREDENTIALS_PATH)
  token_store = Google::Auth::Stores::FileTokenStore.new(file: TOKEN_PATH)
  authorizer = Google::Auth::UserAuthorizer.new(client_id, SCOPE, token_store)
  user_id = "default"

  creds = authorizer.get_credentials(user_id)
  return creds if creds

  puts "Open this in your browser:\n#{authorizer.get_authorization_url(base_url: REDIRECT_BASE)}"

  code = wait_for_code

  authorizer.get_and_store_credentials_from_code(
    user_id: user_id, code: code, base_url: REDIRECT_BASE
  )
end

def gmail_service(user_id="default")
  service = Google::Apis::GmailV1::GmailService.new
  service.client_options.application_name = "Gmail Assistant"
  service.authorization = authorize(user_id)
  service
end