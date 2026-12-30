#!/usr/bin/env bash
#
# Remove all build and compilation artifacts.

cd "$(dirname -- "$0")/.." || exit

# docs, thumbnail, template, check and test output (test references are kept)
artifacts=(out docs/docs.pdf thumbnail.png template/*.pdf tests/*/out tests/*/diff)

for artifact in "${artifacts[@]}"; do
	rm -rf -- "$artifact"
done
