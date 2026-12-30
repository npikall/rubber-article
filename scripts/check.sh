#!/usr/bin/env bash
#
# Run the Typst package checker on the packaged library in out/.

cd "$(dirname -- "$0")/.." || exit

pkg=${1:?usage: check.sh <package> <version>}
version=${2:?usage: check.sh <package> <version>}

TYPST_PACKAGE_PATH=out gotpm install || exit

# a failed check does not fail the script
(cd "out/local/$pkg/$version" && typst-package-check check)

rm -rf out/
