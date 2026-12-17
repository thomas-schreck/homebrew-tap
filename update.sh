#!/bin/sh
# Called by the release workflows:
#   update.sh <version> <zip-sha256> <cli-sha256>     (hexwerk)
#   update.sh lesewerk <version> <zip-sha256>
#   update.sh fernwerk <version> <zip-sha256>
# The formula takes its version from the tarball URL; the casks state it.
set -eu
if [ "${1}" = lesewerk ] || [ "${1}" = fernwerk ]; then
  c="${1}" v="${2}" zip="${3}"
  sed -i.bak -E "s/^  version \".*\"/  version \"${v}\"/; s/^  sha256 \".*\"/  sha256 \"${zip}\"/" "Casks/${c}.rb"
  rm -f "Casks/${c}.rb.bak"
  exit 0
fi
v="${1}" zip="${2}" cli="${3}"
sed -i.bak -E "s/^  version \".*\"/  version \"${v}\"/; s/^  sha256 \".*\"/  sha256 \"${zip}\"/" Casks/hexwerk.rb
sed -i.bak -E "s/^  sha256 \".*\"/  sha256 \"${cli}\"/; s#/download/v[^/]*/hexwerk-cli-[^\"]*\.tar\.gz#/download/v${v}/hexwerk-cli-${v}-arm64.tar.gz#" Formula/hexwerk.rb
rm -f Casks/hexwerk.rb.bak Formula/hexwerk.rb.bak
