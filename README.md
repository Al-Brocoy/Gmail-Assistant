# Gmail-Assistant

## Project Overview
[ In progress...]
Gmail-Assistant is an email management automation system designed to help users maintain an organized inbox and stay informed about important messages.
The system integrates with Gmail to monitor incoming emails, automatically categorize them, determine their priority, and generate concise summaries using AI.

## Currently Built

- Gmail API integration configured through the `google-apis-gmail_v1` Ruby gem.
- OAuth 2.0 authorization for Gmail using `googleauth`.
- Authorization with the Gmail modify scope.
- A local callback server on port `8080` for receiving the OAuth authorization code.
- Persistent OAuth credentials stored in `token.yml` through `Google::Auth::Stores::FileTokenStore`.
- A reusable `gmail_service` helper that applies the authorized credentials to a Gmail API service.

