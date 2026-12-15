#!/bin/bash

# stable-branch.sh
# Prints the branch that https://docs.purchasely.com/docs/<slug> serves.
# This is the ReadMe version marked as default. Needs no ReadMe key.
# Usage: ./scripts/stable-branch.sh [remote]
#
# How it works: ReadMe serves the default version at the URL without a
# version. So https://docs.purchasely.com/vX.Y redirects to the site root
# for the default version only. Every other version keeps its /vX.Y path.

set -euo pipefail

site="https://docs.purchasely.com"
remote="${1:-origin}"
found=""

branches=$(git ls-remote --heads "$remote" 'v[0-9]*' | sed 's#.*refs/heads/##')
if [ -z "$branches" ]; then
  echo "error: no vX.Y branch on remote '$remote'" >&2
  exit 1
fi

for branch in $branches; do
  target=$(curl -s -o /dev/null --max-time 15 -w '%{redirect_url}' "$site/$branch" || true)
  if [ "$target" = "$site/" ]; then
    if [ -n "$found" ]; then
      echo "error: two branches look like the default version: $found and $branch" >&2
      exit 1
    fi
    found="$branch"
  fi
done

if [ -z "$found" ]; then
  echo "error: no branch redirects to $site/. Check the network, then the versions in ReadMe." >&2
  exit 1
fi

echo "$found"
