#!/bin/bash
set -e

: "${GIT_REPO_URL:?GIT_REPO_URL é obrigatório}"
: "${GIT_BRANCH:?GIT_BRANCH é obrigatório}"
: "${GIT_USER_EMAIL:=opencode@sthali.com}"
: "${GIT_USER_NAME:=sthali-opencode}"
: "${OPENCODE_HOST:=0.0.0.0}"
: "${OPENCODE_PORT:=4096}"
: "${OPENCODE_SERVER_USERNAME:=opencode}"
: "${OPENCODE_SERVER_PASSWORD:=opencode}"

git config --global --add safe.directory '*'
git config --global user.email "$GIT_USER_EMAIL"
git config --global user.name  "$GIT_USER_NAME"

if [ -d /workspace/repo/.git ]; then
  git -C /workspace/repo fetch --depth 1 origin "$GIT_BRANCH"
  git -C /workspace/repo checkout -B "$GIT_BRANCH" "origin/$GIT_BRANCH"
else
  rm -rf /workspace/repo
  git clone --depth 1 --branch "$GIT_BRANCH" "$GIT_REPO_URL" /workspace/repo
fi
cd /workspace/repo

export OPENCODE_SERVER_USERNAME
export OPENCODE_SERVER_PASSWORD

exec opencode serve --hostname "$OPENCODE_HOST" --port "$OPENCODE_PORT"
