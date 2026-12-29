#!/usr/bin/env bash
# One-shot GitHub Pages publish: create the repo (if needed), push main, enable Pages via API.
# Run from the site/ directory in Git Bash:
#   GITHUB_USER=xxx GITHUB_REPO=xxx GITHUB_TOKEN=ghp_xxx bash deploy.sh
set -euo pipefail

: "${GITHUB_USER:=starhonor}"
: "${GITHUB_REPO:=starhonor.github.io}"
: "${GITHUB_TOKEN:?set GITHUB_TOKEN to a PAT with repo scope}"
SITE_URL="https://${GITHUB_USER}.github.io/"
if [ "${GITHUB_REPO}" != "${GITHUB_USER}.github.io" ]; then
  SITE_URL="https://${GITHUB_USER}.github.io/${GITHUB_REPO}/"
fi

API="https://api.github.com"
HDR=(-H "Authorization: Bearer ${GITHUB_TOKEN}" -H "Accept: application/vnd.github+json" -H "X-GitHub-Api-Version: 2022-11-28")

echo ">> Checking github.com/${GITHUB_USER}/${GITHUB_REPO} ..."
code=$(curl -sS -o /tmp/zysl_repo.json -w '%{http_code}' "${HDR[@]}" "${API}/repos/${GITHUB_USER}/${GITHUB_REPO}")
if [ "$code" = "404" ]; then
  echo ">> Creating repository ..."
  curl -sS -X POST "${HDR[@]}" "${API}/user/repos" \
    -d "{\"name\":\"${GITHUB_REPO}\",\"description\":\"ZYSL New Energy | 11-language small wind & solar hybrid product catalogue\",\"homepage\":\"${SITE_URL}\",\"private\":false,\"has_issues\":false,\"has_projects\":false,\"has_wiki\":false}" \
    -o /tmp/zysl_create.json
  grep -q '"full_name"' /tmp/zysl_create.json || { echo "Create failed:"; cat /tmp/zysl_create.json; exit 1; }
  echo ">> Repository created."
elif [ "$code" = "200" ]; then
  echo ">> Repository already exists, reusing it."
else
  echo "Unexpected API response ${code}:"; cat /tmp/zysl_repo.json; exit 1
fi

# Ensure a git repo + a clean main branch with one commit
if [ ! -d .git ]; then git init -q; fi
[ -z "$(git config user.name || true)" ]  && git config user.name  "${GIT_AUTHOR_NAME:-${GITHUB_USER}}"
[ -z "$(git config user.email || true)" ] && git config user.email "${GIT_AUTHOR_EMAIL:-${GITHUB_USER}@users.noreply.github.com}"
git add -A
if ! git diff --cached --quiet; then
  git commit -q -m "ZYSL New Energy static site + 11-language 2026 catalogue"
fi
git branch -M main

echo ">> Pushing to GitHub ..."
git -c credential.helper= push "https://x-access-token:${GITHUB_TOKEN}@github.com/${GITHUB_USER}/${GITHUB_REPO}.git" HEAD:refs/heads/main

echo ">> Configuring Pages source = GitHub Actions ..."
curl -sS -X POST "${HDR[@]}" "${API}/repos/${GITHUB_USER}/${GITHUB_REPO}/pages" \
  -d '{"build_type":"workflow"}' -o /tmp/zysl_pages.json || true

echo
echo "Done.  ${SITE_URL}"
echo "If Pages is not live in ~2 min, check:"
echo "  https://github.com/${GITHUB_USER}/${GITHUB_REPO}/actions"
echo "  Settings -> Pages -> Build and deployment -> Source: GitHub Actions"
