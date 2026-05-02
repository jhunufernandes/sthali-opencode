# sthali-opencode

Dockerized setup to run `opencode` against a target git repo with optional Cloudflare Tunnel.

## Quick start

1) Create your env file

```bash
cp .env.sample .env
```

2) Edit `.env` with your repo and credentials

3) Build and run

```bash
docker compose up -d --build
```

## Environment variables

Required

- `GIT_REPO_URL` Git repository to clone.
- `GIT_BRANCH` Branch to checkout.
- `CF_CLOUDFLARED_TUNNEL_TOKEN` Token for Cloudflare Tunnel.

Optional

- `GIT_USER_EMAIL` Git user email.
- `GIT_USER_NAME` Git user name.
- `OPENCODE_HOST` Bind address for the server.
- `OPENCODE_PORT` Bind port for the server.
- `OPENCODE_SERVER_USERNAME` Basic auth username.
- `OPENCODE_SERVER_PASSWORD` Basic auth password.


## How it works

- The container clones the repo into `/workspace/repo` and checks out `GIT_BRANCH`.
- `opencode` runs in server mode and binds to `OPENCODE_HOST:OPENCODE_PORT`.
- If `cloudflared` is enabled in compose, it shares the opencode network namespace.

## Scripts

- `docker_build.sh` Build the image.
- `compose_up.sh` Run the stack.

## Notes

- For local debugging, you can run `docker compose config` to see resolved values.
