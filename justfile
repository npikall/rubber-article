# https://just.systems
set default-list

root := justfile_directory()
export TYPST_ROOT := root

pkg := "rubber-article"
version := `gotpm bump --show-current`

alias i := install
alias u := uninstall

# generate manual
docs:
    gotpm run compile docs/docs.typ docs/docs.pdf

# generate the thumbnail
thumbnail:
    gotpm run compile --creation-timestamp=0 docs/thumbnail.typ thumbnail.png

# compile the template against the working copy, which may not be published yet
template:
    TYPST_PACKAGE_PATH=out gotpm install --force -n preview
    TYPST_PACKAGE_PATH=out gotpm run compile template/main.typ
    rm -rf out/

# run test suite
test *args:
    tt run {{ args }}

# update test cases
test-update *args:
    tt update {{ args }}

# install the package (default "@local" prefix)
install ns="local" *args:
    gotpm install --force -n {{ ns }} {{ args }}

# uninstalls the package (default "@local" prefix)
uninstall ns="local" *args:
    gotpm uninstall {{ pkg }} -V {{ version }} -n {{ ns }} {{ args }}

# package the library into the specified destination folder
package target:
    TYPST_PACKAGE_PATH="{{ target }}" gotpm install

# run typst package checker
check: thumbnail
    ./scripts/check.sh {{ pkg }} {{ version }}

# run ci suite (test, doc, thumbnail)
ci: test template docs thumbnail check

# remove all build and compilation artifacts
clean:
    ./scripts/clean.sh

# update the package version
bump incr="patch":
    ./scripts/bump.sh {{ incr }}

# write the changelog from commit messages (gh:pawamoy/git-changelog)
changelog version=`gotpm bump -c`:
    git-changelog -Tio CHANGELOG.md -B="{{ version }}" -c conventional

# make a new release [target:<major|minor|patch> or semver]
release target:
    ./scripts/release.sh {{ target }}
