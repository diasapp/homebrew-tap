#!/bin/bash
# Points Formula/dias.rb at a dias-cli release.
#
#   update-formula.sh <checksums.txt>
#
# The checksums file of a release names its archives, so it gives the version and all four hashes.
set -euo pipefail

sums=$1
formula="$(dirname "$0")/../../Formula/dias.rb"

version=$(sed -nE 's/^[0-9a-f]{64}  dias-(.+)-darwin-arm64\.tar\.gz$/\1/p' "$sums")
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "No version in $sums" >&2; exit 1; }

for target in darwin-arm64 darwin-x64 linux-arm64 linux-x64; do
  sha=$(sed -nE "s/^([0-9a-f]{64})  dias-$version-$target\.tar\.gz\$/\1/p" "$sums")
  [[ $sha =~ ^[0-9a-f]{64}$ ]] || { echo "No hash for $target in $sums" >&2; exit 1; }
  # The sha256 line follows the url line of its target.
  awk -v version="$version" -v target="$target" -v sha="$sha" '
    /^ *url "https:/ && index($0, "-" target ".tar.gz\"") {
      sub(/\/download\/.*"/, "/download/v" version "/dias-" version "-" target ".tar.gz\"")
      print; found = 1; next
    }
    found == 1 && /^ *sha256 "/ { sub(/"[0-9a-f]*"/, "\"" sha "\""); found = 2 }
    { print }
    END { if (found != 2) exit 1 }
  ' "$formula" > "$formula.new" || { rm -f "$formula.new"; echo "No $target block in $formula" >&2; exit 1; }
  mv "$formula.new" "$formula"
done
echo "$version"
