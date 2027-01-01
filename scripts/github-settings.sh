#!/bin/sh
# Applies the GitHub settings that a repository does not copy from its template.
# Needs the GitHub CLI, signed in as an admin of the repository. Safe to run again.
set -eu
cd "$(dirname "$0")/.."
repo=$(gh repo view --json nameWithOwner --jq .nameWithOwner)
echo "Configuring $repo"

# Some settings depend on the plan or the language, so a refusal is reported and the rest goes on.
try() {
  what=$1
  shift
  if "$@" > /dev/null 2>&1; then echo "  ok       $what"; else echo "  skipped  $what"; fi
}

try 'Discussions on, wiki off' gh repo edit "$repo" --enable-discussions --enable-wiki=false
try 'squash merges titled by the pull request' gh api -X PATCH "repos/$repo" \
  -F allow_squash_merge=true -F allow_merge_commit=false -F allow_rebase_merge=false \
  -F allow_auto_merge=true -F delete_branch_on_merge=true \
  -f squash_merge_commit_title=PR_TITLE -f squash_merge_commit_message=PR_BODY
try 'private vulnerability reports' gh api -X PUT "repos/$repo/private-vulnerability-reporting"
try 'Dependabot alerts' gh api -X PUT "repos/$repo/vulnerability-alerts"
try 'Dependabot security updates' gh api -X PUT "repos/$repo/automated-security-fixes"
try 'secret scanning with push protection' gh repo edit "$repo" --enable-secret-scanning --enable-secret-scanning-push-protection
try 'CodeQL' gh api -X PATCH "repos/$repo/code-scanning/default-setup" -f state=configured
try 'Release Please can open pull requests' gh api -X PUT "repos/$repo/actions/permissions/workflow" \
  -f default_workflow_permissions=read -F can_approve_pull_request_reviews=true
# A template has nothing to release. The projects created from it do.
if [ "$(gh repo view --json isTemplate --jq .isTemplate)" = false ]; then
  try 'releases from main' gh variable set RELEASES -R "$repo" --body true
fi
try 'label: good first issue' gh label create 'good first issue' -R "$repo" --force --color 7057ff --description 'Small task with a starting point'
try 'label: help wanted' gh label create 'help wanted' -R "$repo" --force --color 008672 --description 'Open to anyone'
try 'label: claimed' gh label create claimed -R "$repo" --force --color fbca04 --description 'Someone is working on it'
try 'label: github_actions' gh label create github_actions -R "$repo" --force --color 000000 --description 'Changes the GitHub Actions workflows'

id=$(gh api "repos/$repo/rulesets" --jq '.[] | select(.name == "Protect main") | .id' 2> /dev/null || true)
if [ -n "$id" ]; then
  try 'protected main' gh api -X PUT "repos/$repo/rulesets/$id" --input .github/rulesets/main.json
else
  try 'protected main' gh api -X POST "repos/$repo/rulesets" --input .github/rulesets/main.json
fi
