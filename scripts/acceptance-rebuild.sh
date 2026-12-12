#!/usr/bin/env bash
# Reuse an acceptance build after a reviewed patch, preserving the old source.
set -euo pipefail
repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
[[ $# == 1 ]] || { echo "Usage: bash $0 /absolute/acceptance/run-directory" >&2; exit 1; }
run_dir=$(cd -- "$1" && pwd -P)
[[ "$(cat "$run_dir/build/.qownnotes-source")" == "$run_dir/source" ]]
test -x "$run_dir/build/QOwnNotes"
work_dir=$(mktemp -d "$run_dir/rebuild-XXXXXXXX")
mkdir -p "$repo_dir/reports/acceptance"
log_file="$repo_dir/reports/acceptance/$(basename "$run_dir")-$(basename "$work_dir").log"
exec > >(tee "$log_file") 2>&1
trap 'result=$?; printf "\nREBUILD_RESULT=%s\nREBUILD_WORK_DIR=%s\nLOG=%s\n" "$result" "$work_dir" "$log_file"' EXIT
date -u --iso-8601=seconds
printf 'SOURCE_COMMIT='
git -C "$repo_dir" rev-parse HEAD
# Only these two reviewed tracked files changed for the subfolder fix.
git -c core.filemode=false -C "$repo_dir" diff --binary HEAD > "$work_dir/candidate.patch"
git -c core.filemode=false -C "$repo_dir" diff --name-only HEAD > "$work_dir/changed-files.txt"
while IFS= read -r file; do
    case "$file" in src/mainwindow.cpp|scripts/package-deb.sh) ;;
        *) echo "Unexpected source change: $file. Use a fresh acceptance build." >&2; exit 1 ;;
    esac
done < "$work_dir/changed-files.txt"
cp "$run_dir/source/src/mainwindow.cpp" "$work_dir/mainwindow.cpp.before"
cp "$run_dir/source/scripts/package-deb.sh" "$work_dir/package-deb.sh.before"
cp "$run_dir/candidate.patch" "$work_dir/candidate.patch.before"
cp "$run_dir/build/QOwnNotes" "$work_dir/QOwnNotes.before"
cp "$repo_dir/src/mainwindow.cpp" "$run_dir/source/src/mainwindow.cpp"
cp "$repo_dir/scripts/package-deb.sh" "$run_dir/source/scripts/package-deb.sh"
cp "$work_dir/candidate.patch" "$run_dir/candidate.patch"
sha256sum "$run_dir/candidate.patch"
BUILD_DIR="$run_dir/build" JOBS="${JOBS:-1}" bash "$run_dir/source/scripts/build.sh"
mkdir "$work_dir/config" "$work_dir/data" "$work_dir/cache"
XDG_CONFIG_HOME="$work_dir/config" XDG_DATA_HOME="$work_dir/data" \
    XDG_CACHE_HOME="$work_dir/cache" QT_QPA_PLATFORM=offscreen \
    "$run_dir/build/QOwnNotes" --version
echo 'REBUILD PASSED. The subfolder regression still needs a GUI retest.'
