#!/usr/bin/env bash
set -euo pipefail

# Build the pull request title and body from the changes in the working tree.
# Run this after the version/hash updaters and before create-pull-request.
# Arguments: <body-file> <title-file>, e.g. "$RUNNER_TEMP/pr-body.md" "$RUNNER_TEMP/pr-title.txt".

if [[ $# -ne 2 ]]; then
  echo "usage: $0 <body-file> <title-file>" >&2
  exit 2
fi

body_file=$1
title_file=$2
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
cd "$root"

command -v jq >/dev/null || {
  echo "error: jq is required" >&2
  exit 1
}

changes=()
titles=()
lock_title=

# flake.lock: report the nixpkgs date, falling back to short revisions when
# the lock moved more than once on the same day.
if ! git diff --quiet -- flake.lock; then
  old_lock=$(git show HEAD:flake.lock)
  new_lock=$(cat flake.lock)

  old_rev=$(jq -r '.nodes.nixpkgs.locked.rev // empty' <<<"${old_lock}")
  new_rev=$(jq -r '.nodes.nixpkgs.locked.rev // empty' <<<"${new_lock}")
  old_date=$(jq -r '.nodes.nixpkgs.locked.lastModified // empty | if type == "number" then (todate[0:10]) else . end' <<<"${old_lock}")
  new_date=$(jq -r '.nodes.nixpkgs.locked.lastModified // empty | if type == "number" then (todate[0:10]) else . end' <<<"${new_lock}")

  if [[ -n ${old_rev} && -n ${new_rev} && ${old_rev} != "${new_rev}" ]]; then
    if [[ -n ${old_date} && -n ${new_date} && ${old_date} != "${new_date}" ]]; then
      changes+=("- \`flake.lock\`: nixpkgs \`${old_date}\` → \`${new_date}\`")
      lock_title="nixpkgs: ${old_date} -> ${new_date}"
    else
      changes+=("- \`flake.lock\`: nixpkgs \`${old_rev:0:12}\` → \`${new_rev:0:12}\`")
      lock_title="nixpkgs: ${old_rev:0:8} -> ${new_rev:0:8}"
    fi
  else
    changes+=("- \`flake.lock\`: inputs refreshed")
    lock_title="nixpkgs: lock refreshed"
  fi
fi

# Font packages: version changes are the interesting ones. If only the asset
# was replaced under the same version, report the hash refresh instead.
for file in pkgs/*.nix; do
  [[ -e ${file} ]] || continue
  label=$(basename "${file}" .nix)

  if ! git cat-file -e "HEAD:${file}" 2>/dev/null; then
    changes+=("- \`${label}\`: new package")
    titles+=("${label}: new package")
    continue
  fi

  old_content=$(git show "HEAD:${file}")
  old_version=$(sed -n 's/^[[:space:]]*version = "\([^"]*\)";.*/\1/p' <<<"${old_content}" | head -n 1)
  new_version=$(sed -n 's/^[[:space:]]*version = "\([^"]*\)";.*/\1/p' "${file}" | head -n 1)
  old_hash=$(sed -n 's/^[[:space:]]*hash = "\([^"]*\)";.*/\1/p' <<<"${old_content}" | head -n 1)
  new_hash=$(sed -n 's/^[[:space:]]*hash = "\([^"]*\)";.*/\1/p' "${file}" | head -n 1)

  if [[ -n ${old_version} && -n ${new_version} && ${old_version} != "${new_version}" ]]; then
    changes+=("- \`${label}\`: \`${old_version}\` → \`${new_version}\`")
    titles+=("${label}: ${old_version} -> ${new_version}")
  elif [[ -n ${old_hash} && -n ${new_hash} && ${old_hash} != "${new_hash}" ]]; then
    changes+=("- \`${label}\`: source hash refreshed")
    titles+=("${label}: hash refreshed")
  fi
done

if ((${#titles[@]} > 1)); then
  mapfile -t titles < <(printf '%s\n' "${titles[@]}" | sort)
fi
if [[ -n ${lock_title} ]]; then
  titles+=("${lock_title}")
fi

if ((${#titles[@]} == 0)) && ! git diff --quiet -- README.md; then
  titles+=("docs: sync README font versions")
fi

if ((${#titles[@]} == 0)); then
  title="chore: update flake.lock and font sources"
elif ((${#titles[@]} == 1)); then
  title=${titles[0]}
else
  title=$(printf '%s, ' "${titles[@]}")
  title=${title%, }
  # Pull request titles cap at 256, and the squash subject also appends the
  # pull request number.
  if ((${#title} > 240)); then
    title="${titles[0]} (+$((${#titles[@]} - 1)))"
  fi
fi

mkdir -p "$(dirname "${body_file}")" "$(dirname "${title_file}")"
{
  cat <<'EOF'
This PR refreshes:

- `flake.lock` via `nix flake update`
- versions and URLs for GitHub-release-backed packages in `pkgs/*.nix`
- fixed-output hashes for release assets in `pkgs/*.nix`
- the `**Version**` lines in `README.md`

### Changes

EOF

  if ((${#changes[@]} > 0)); then
    printf '%s\n' "${changes[@]}"
  else
    printf '%s\n' "- See the diff for details."
  fi

  cat <<'EOF'

Fonts hosted in this repository are skipped by the version updater and remain manually versioned. The result was validated with `nix build .#default --no-link`.
EOF
} >"${body_file}"

printf '%s\n' "${title}" >"${title_file}"
echo "wrote ${body_file}"
echo "title: ${title}"
