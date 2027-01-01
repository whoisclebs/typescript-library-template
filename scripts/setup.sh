#!/bin/sh
# Turns a copy of this template into your project. Run it once: sh scripts/setup.sh
# It reads the owner and the name from the `origin` remote, renames the example project,
# swaps in the README for your project and deletes the files that only the template needs.
set -eu
cd "$(dirname "$0")/.."

template='typescript-library-template'
slug=$(git remote get-url origin | sed -E 's#\.git$##; s#^.*[:/]([^/:]+/[^/]+)$#\1#')
owner=${slug%%/*}
repo=${slug#*/}
name=$(printf '%s' "$repo" | tr '[:upper:]' '[:lower:]' | tr -c 'a-z0-9' '-' | sed -E 's/-+/-/g; s/^-|-$//g')
snake=$(printf '%s' "$name" | tr '-' '_')
flat=$(printf '%s' "$name" | tr -d '-')

fail() { echo "$1" >&2; exit 1; }
[ "$repo" != "$template" ] || fail "origin is still $slug. Create your repository from the template first."
case $name in [a-z]*) ;; *) fail "'$repo' must start with a letter to be a package name." ;; esac
[ -z "$(git status --porcelain)" ] || fail 'Commit or stash your changes first.'

git rm -rq --cached scripts/setup.sh .github/FUNDING.yml
rm scripts/setup.sh .github/FUNDING.yml
mv .template/README README.md
rm -r .template

git add -A

# The order matters: the repository name may contain the example name.
git grep -lIz -e whoisclebs -e my-project -e my_project -e myproject -e "$template" |
  xargs -0 sed -i.setup-bak -e "s/whoisclebs/$owner/g" \
    -e "s/my-project/$name/g" -e "s/my_project/$snake/g" -e "s/myproject/$flat/g" \
    -e "s/$template/$repo/g"
git ls-files | grep -E 'my-project|my_project|myproject' | while IFS= read -r file; do
  new=$(printf '%s' "$file" | sed -e "s/my-project/$name/g" -e "s/my_project/$snake/g" -e "s/myproject/$flat/g")
  mkdir -p "$(dirname "$new")"
  mv "$file" "$new"
done
sed -i.setup-bak "s/^Copyright (c) [0-9]*/Copyright (c) $(date +%Y)/" LICENSE
find . -name '*.setup-bak' -not -path './.git/*' -delete
find . -type d -empty -not -path './.git/*' -delete
git add -A

cat <<EOF
$slug is ready. Next:

  1. Write what the project does in README.md.
  2. Run the checks in docs/development.md.
  3. git commit -m 'feat: start the project' && git push
  4. sh scripts/github-settings.sh   (labels, Discussions, security alerts, protected main)
EOF
