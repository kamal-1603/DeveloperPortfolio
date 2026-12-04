
# API Summary

## 1. What is a REST API?

A REST API is a way for applications to communicate
with each other over the internet using HTTP methods.
It allows applications to send and receive data.

## 2. HTTP Status Codes

- 200 OK: The request was successful.
- 404 Not Found: The requested resource could not be found.

## 3. jq Filter Used

Filter:

{ name: .name, repos: .public_repos,
  followers: .followers, joined: .created_at }

Explanation:

- .name: Extracts the GitHub user's name.
- .public_repos: Extracts public repository count.
- .followers: Extracts follower count.
- .created_at: Extracts account creation date.
