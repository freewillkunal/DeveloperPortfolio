# REST API & JSON Analysis Summary

## What is a REST API?
A REST API (Representational State Transfer Application Programming Interface) is a standardized web architecture that allows software applications to communicate over HTTP. Clients send requests using standard HTTP methods like `GET` or `POST` to specific endpoint URLs and receive structured data—most commonly in JSON format—in response.

## HTTP Status Codes Observed
* **200 OK:** Indicates that the HTTP request succeeded and the server returned the requested JSON resource (observed when fetching `/users/freewillkunal` and `/posts`).
* **404 Not Found:** Indicates that the requested endpoint or resource does not exist on the server (e.g., querying a non-existent username or invalid URL path).

## Explanation of the `jq` Filter
```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
