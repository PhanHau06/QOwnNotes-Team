#!/usr/bin/env bash
# Stage and inspect a package from an existing acceptance build; no sudo or install.
set -euo pipefail
repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
[[ $# == 1 ]] || { echo "Usage: bash $0 /absolute/acceptance/run-directory" >&2; exit 1; }
run_dir=$(cd -- "$1" && pwd -P)
version=${PACKAGE_VERSION:-24.12.7+team3}
test -x "$run_dir/build/QOwnNotes"
test -f "$run_dir/source/scripts/package-deb.sh"
[[ "$(cat "$run_dir/build/.qownnotes-source")" == "$run_dir/source" ]]
for tool in dpkg-deb dpkg-shlibdeps make sha256sum ldd; do
    command -v "$tool" >/dev/null || { echo "Missing prerequisite: $tool" >&2; exit 1; }
done
work_dir=$(mktemp -d "$run_dir/package-XXXXXXXX")
mkdir -p "$repo_dir/reports/acceptance"
log_file="$repo_dir/reports/acceptance/$(basename "$run_dir")-$(basename "$work_dir").log"
exec > >(tee "$log_file") 2>&1
trap 'result=$?; printf "\nPACKAGE_RESULT=%s\nPACKAGE_WORK_DIR=%s\nLOG=%s\n" "$result" "$work_dir" "$log_file"' EXIT
date -u --iso-8601=seconds
sha256sum "$run_dir/build/QOwnNotes" "$run_dir/candidate.patch"
make -C "$run_dir/build" INSTALL_ROOT="$work_dir/stage" install
STAGE_DIR="$work_dir/stage" META_DIR="$work_dir/meta" OUTPUT_DIR="$work_dir/output" \
    PACKAGE_VERSION="$version" bash "$run_dir/source/scripts/package-deb.sh"
package="$work_dir/output/qownnotes-team_${version}_$(dpkg --print-architecture).deb"
dpkg-deb --contents "$package"
ldd "$work_dir/stage/usr/bin/QOwnNotes" > "$work_dir/ldd.txt"
cat "$work_dir/ldd.txt"
if grep -q 'not found' "$work_dir/ldd.txt"; then
    echo 'Missing runtime libraries on the build VM.' >&2
    exit 1
fi
test -s "$work_dir/stage/usr/share/doc/qownnotes-team/LICENSE"
if command -v desktop-file-validate >/dev/null; then
    desktop-file-validate "$work_dir/stage/usr/share/applications/PBE.QOwnNotes.desktop"
fi
output="$repo_dir/packages/$(basename "$run_dir")/$(basename "$work_dir")"
mkdir -p "$output"
cp "$package" "$output/"
sha256sum "$output/$(basename "$package")"
printf '\nPACKAGE CREATED AND INSPECTED: %s\nGUI and install/remove/reinstall acceptance remain required.\n' "$output/$(basename "$package")"
