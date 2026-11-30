#!/usr/bin/env bash
set -euo pipefail

# Refresh the `hash` of every fetchurl-based font package from its URL.
#
# The URL is taken from the evaluated flake, so packages that interpolate
# `version` into the URL behave exactly like packages with a literal one.
# Version/URL bumps are handled by update-font-versions.sh before this runs;
# this script only verifies that the hash matches the current URL.

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
cd "$root"

command -v nix >/dev/null || {
  echo "error: nix is required" >&2
  exit 1
}

command -v jq >/dev/null || {
  echo "error: jq is required" >&2
  exit 1
}

system=${FONT_SYSTEM:-x86_64-linux}

# A package with one src reports that URL. A package that publishes several
# release assets lists them in passthru.updateUrls, in the same order as the
# hash lines in its source file.
metadata=$(nix eval --json "path:${root}#packages.${system}" --apply '
  ps: builtins.mapAttrs (n: v: {
    urls =
      if v ? updateUrls then
        v.updateUrls
      else if (v.src.url or null) == null then
        [ ]
      else
        [ v.src.url ];
  }) (removeAttrs ps [ "default" ])
')

changed=0

for file in pkgs/*.nix; do
  label=$(basename "${file}" .nix)
  mapfile -t urls < <(jq -r --arg n "${label}" '.[$n].urls // [] | .[]' <<<"${metadata}")

  if ((${#urls[@]} == 0)); then
    echo "skip ${file}: no fetchurl URL"
    continue
  fi

  mapfile -t old_hashes < <(sed -n 's/^[[:space:]]*hash = "\([^"]*\)";.*/\1/p' "${file}")

  if ((${#old_hashes[@]} == 0)); then
    echo "skip ${file}: no hash"
    continue
  fi

  # Packages that do not opt in still have a single tracked URL. Only its
  # first hash is refreshed, so an extra pinned file is left alone.
  if ((${#urls[@]} == 1)); then
    old_hashes=("${old_hashes[0]}")
  elif ((${#old_hashes[@]} != ${#urls[@]})); then
    echo "error: ${file} has ${#old_hashes[@]} hashes for ${#urls[@]} update URLs" >&2
    exit 1
  fi

  echo "checking ${file}"
  for index in "${!urls[@]}"; do
    url=${urls[index]}
    old_hash=${old_hashes[index]}
    echo "  url: ${url}"

    new_hash=$(
      nix store prefetch-file --json --hash-type sha256 "$url" |
        jq -er '.hash'
    )

    if [[ ${new_hash} == "${old_hash}" ]]; then
      echo "  hash unchanged: ${new_hash}"
      continue
    fi

    echo "  updating hash: ${old_hash} -> ${new_hash}"
    INDEX=${index} NEW_HASH=${new_hash} \
      perl -0pi -e '
        my $n = $ENV{INDEX};
        my $i = 0;
        s{^([ \t]*hash = ")([^"]*)(";)}{
          $i++ == $n ? $1 . $ENV{NEW_HASH} . $3 : $&
        }mge;
      ' "${file}"
    changed=1
  done
done

if ((changed == 0)); then
  echo "all font hashes are up to date"
else
  echo "updated at least one font hash"
fi
