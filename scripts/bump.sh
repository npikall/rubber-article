#!/usr/bin/env bash
#
# Bump the version of the Typst package in various files.

files=(README.md template/main.typ docs/docs.typ)

fatal() {
	echo "error: $*" >&2
	exit 1
}

update_file() {
	local old=$1
	local new=$2
	local file=$3
	local content

	[[ -f $file ]] || fatal "no such file: $file"

	# read returns non-zero at EOF, but keeps trailing newlines
	IFS= read -r -d '' content <"$file"
	printf '%s' "${content//"$old"/$new}" >"$file" ||
		fatal "failed to write: $file"

	echo "$old -> $new: $file"
}

main() {
	local incr=$1
	local old new file

	(($# == 1)) || fatal "usage: ${0##*/} <major|minor|patch|semver>"

	old=$(gotpm bump --show-current) || fatal "failed to read the current version"
	new=$(gotpm bump "$incr" --show-next) || fatal "failed to compute the next version"

	for file in "${files[@]}"; do
		update_file "$old" "$new" "$file"
	done

	gotpm bump "$incr" || fatal "failed to bump the package version"
}

main "$@"
