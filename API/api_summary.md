# REST API Summary

## What Is a REST API?

A REST API (Representational State Transfer Application Programming Interface) allows client applications to request or exchange data over HTTP using standard methods like `GET` and structured formats such as JSON. Because requests are stateless, scripts, web applications, and services can communicate reliably over standard web URLs.

## HTTP Status Codes Observed

- **200 (OK):** The request succeeded and the server returned the requested data payload.
- **404 (Not Found):** The requested resource or endpoint URL could not be found on the server.

## jq Filter Breakdown

Filter used on `API/github_profile.json`:

```jq
{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}
