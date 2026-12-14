# Reach

Is a club host up? Type a hostname or an IP. Reach checks it once and keeps the reply.

Express and a static page. No database.

## Features

- Check one host
- Recent example checks
- Health check at `/health`

## Run locally

Node 18+. `ping` and `nc` must be on the PATH (`iputils-ping` and
`netcat-openbsd` on Debian and Ubuntu).

```bash
npm ci
npm start
```

Open http://localhost:3000.

## Run with Docker

```bash
docker compose up --build
```

The image installs `ping` and `nc`. Reach uses TCP ports 443 and 80 as a
fallback on managed platforms that do not permit ICMP ping. The app listens on
port 3000.

Strict npm TLS verification is enabled by default. If a local HTTPS-inspecting
proxy prevents Docker from installing dependencies, set
`REACH_NPM_STRICT_SSL=false` only for the local build.

## Project layout

```
server.js         Routes and the check
public/           Styles
desk.txt          A desk note the page does not show
```

## Assignment notes

Host this somewhere your classmates and instructor can reach. Walk the running app until you can explain:

- what process sends the check
- what the form accepts
- what a reply looks like when the host answers and when it does not
- what else is in the repo that the page does not link

Then look for a security defect in the running system, document how to trigger it, and patch it without breaking a normal host check. Submit the hosted URL, a short architecture sketch, the writeup, and the patched repo.
