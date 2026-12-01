#!/usr/bin/env bash
# WordPress reads the version from the plugin header and WordPress.org serves the SVN tag named by "Stable tag",
# so both must carry the release version. Run from the repository root.
set -euo pipefail

version="${1:?usage: scripts/stamp-version.sh <version>}"
plugin=src/woo_relay_shipping.php
readme=src/readme.txt

VERSION="$version" perl -pi -e 's/^( \* Version:\s*).*/$1$ENV{VERSION}/' "$plugin"
VERSION="$version" perl -pi -e 's/^(Stable tag:\s*).*/$1$ENV{VERSION}/' "$readme"

grep -Fqx " * Version: $version" "$plugin" || { echo "Version: not stamped in $plugin" >&2; exit 1; }
grep -Fqx "Stable tag: $version" "$readme" || { echo "Stable tag: not stamped in $readme" >&2; exit 1; }
