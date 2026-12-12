#!/usr/bin/env bash
# Build an isolated copy of the current tracked source and its uncommitted patch.
set -euo pipefail
repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
log_dir="$repo_dir/reports/acceptance"
mkdir -p "$log_dir"
run_dir=$(mktemp -d "$HOME/qownnotes-acceptance-XXXXXXXX")
log_file="$log_dir/$(basename "$run_dir").log"
exec > >(tee "$log_file") 2>&1
trap 'result=$?; printf "\nRESULT=%s\nWORK_DIR=%s\nLOG=%s\n" "$result" "$run_dir" "$log_file"' EXIT
printf 'UTC: '; date -u --iso-8601=seconds
cat /etc/os-release
uname -m
for tool in git python3 qmake lrelease make g++ tar; do
    command -v "$tool" >/dev/null || { echo "Missing prerequisite: $tool (see scripts/setup-ubuntu.sh)"; exit 1; }
done
qmake -query QT_VERSION
g++ --version | head -n 1
# Ubuntu 20.04's Git ignores safe.directory passed with -c. Ask for an
# explicit exception for this shared checkout rather than trusting all paths.
if ! source_commit=$(git -C "$repo_dir" rev-parse HEAD); then
    printf '\nCannot read shared checkout. If Git reported dubious ownership, run:\n'
    printf 'git config --global --add safe.directory %q\n' "$repo_dir"
    printf 'Then rerun this script as your normal user.\n'
    exit 1
fi
printf 'SOURCE_COMMIT=%s\n' "$source_commit"
# VirtualBox shared mounts can report executable bits for every file.
git -c core.filemode=false -C "$repo_dir" diff --binary HEAD > "$run_dir/candidate.patch"
# Export through the already trusted working checkout. A local clone invokes
# upload-pack against .git, which older Git treats as a separate unsafe path.
mkdir "$run_dir/source"
git -C "$repo_dir" archive "$source_commit" | tar -xf - -C "$run_dir/source"
git -C "$run_dir/source" init -q
git -C "$run_dir/source" config core.autocrlf false
git -C "$run_dir/source" config core.filemode false
git -C "$run_dir/source" add --all
if [[ -s "$run_dir/candidate.patch" ]]; then
    git -C "$run_dir/source" apply "$run_dir/candidate.patch"
fi
git -C "$run_dir/source" diff --stat
sha256sum "$run_dir/candidate.patch"
BUILD_DIR="$run_dir/build" JOBS="${JOBS:-1}" bash "$run_dir/source/scripts/build.sh"
mkdir -p "$run_dir/config" "$run_dir/data" "$run_dir/cache"
XDG_CONFIG_HOME="$run_dir/config" XDG_DATA_HOME="$run_dir/data" \
    XDG_CACHE_HOME="$run_dir/cache" QT_QPA_PLATFORM=offscreen \
    "$run_dir/build/QOwnNotes" --version
printf '\nBUILD PASSED. GUI and package acceptance are still required.\nExecutable: %s\n' "$run_dir/build/QOwnNotes"
