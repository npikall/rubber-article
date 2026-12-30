#!/usr/bin/env bash
#
# Draft a new Release.

cd "$(dirname -- "$0")/.." || exit

target=${1:?usage: release.sh <major|minor|patch|semver>}

ensure_clean() {
	local changes
	changes=$(jj diff --summary) && [[ -z $changes ]]
}

commit_and_tag() {
	local version=$1
	jj commit -m "chore(release): bumped version to $version" || return
	jj tag set "v$version" -r @-
}

die() {
	echo "error: $1" >&2
	exit 1
}

command -v jj >/dev/null || die 'jj is not installed'
ensure_clean || die 'commit your changes first'
just test && just check || die 'tests or package check failed'
just bump "$target" || exit
version=$(gotpm bump --show-current) || exit
just changelog "$version" || exit
commit_and_tag "$version" || exit

printf '\033[32m%s\033[0m\n' "Release committed and tagged. Move the main bookmark to @-, then push it and the tag."
