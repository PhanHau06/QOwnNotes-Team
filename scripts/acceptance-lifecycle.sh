#!/usr/bin/env bash
# Back up test notes, remove only qownnotes-team, reinstall, and compare data.
# APT keeps its interactive confirmation prompts. No purge or autoremove.
set -euo pipefail
umask 077
repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
[[ $# == 1 ]] || { echo "Usage: bash $0 /absolute/path/to/team3.deb" >&2; exit 1; }
package=$(realpath -- "$1")
test -f "$package"
notes_dir="$HOME/Documents/Notes-Test"
test -d "$notes_dir"
if pgrep -x QOwnNotes >/dev/null; then
    echo 'Close QOwnNotes with Note / Quit before running this script.' >&2
    exit 1
fi
[[ "$(dpkg-query -W -f='${Version}' qownnotes-team)" == 24.12.7+team3 ]]
[[ "$(dpkg-deb -f "$package" Package)" == qownnotes-team ]]
[[ "$(dpkg-deb -f "$package" Version)" == 24.12.7+team3 ]]
expected=120f35f8bd7300052a207310da99052bc66fc98559ae057d09bd6218fe5d16f8
[[ "$(sha256sum "$package" | cut -d ' ' -f 1)" == "$expected" ]]
work_dir=$(mktemp -d "$HOME/qownnotes-lifecycle-XXXXXXXX")
mkdir -p "$repo_dir/reports/acceptance"
log_file="$repo_dir/reports/acceptance/$(basename "$work_dir").log"
exec > >(tee "$log_file") 2>&1
trap 'result=$?; printf "\nLIFECYCLE_RESULT=%s\nBACKUP_DIR=%s\nLOG=%s\n" "$result" "$work_dir" "$log_file"' EXIT
date -u --iso-8601=seconds
sha256sum /usr/bin/QOwnNotes > "$work_dir/binary-before.sha256"
tar -czf "$work_dir/notes-backup.tar.gz" -C "$notes_dir" .
python3 "$repo_dir/scripts/acceptance-data.py" snapshot "$notes_dir" "$work_dir/notes-before.json"
cp "$package" "$work_dir/team3.deb"
echo "BACKUP_READY=$work_dir/notes-backup.tar.gz"
echo 'APT will now ask to remove qownnotes-team. Review its plan before answering.'
sudo apt remove qownnotes-team
if [[ "$(dpkg-query -W -f='${db:Status-Status}' qownnotes-team 2>/dev/null || true)" == installed ]]; then
    echo 'Package is still installed.' >&2; exit 1
fi
test ! -e /usr/bin/QOwnNotes
echo REMOVE_CHECK=PASS
python3 "$repo_dir/scripts/acceptance-data.py" check "$notes_dir" "$work_dir/notes-before.json"
sudo apt install "$work_dir/team3.deb"
[[ "$(dpkg-query -W -f='${Version}' qownnotes-team)" == 24.12.7+team3 ]]
sha256sum -c "$work_dir/binary-before.sha256"
python3 "$repo_dir/scripts/acceptance-data.py" check "$notes_dir" "$work_dir/notes-before.json"
mkdir "$work_dir/config" "$work_dir/data" "$work_dir/cache"
XDG_CONFIG_HOME="$work_dir/config" XDG_DATA_HOME="$work_dir/data" \
    XDG_CACHE_HOME="$work_dir/cache" QT_QPA_PLATFORM=offscreen /usr/bin/QOwnNotes --version
echo 'LIFECYCLE PASSED on the current development VM. Reopen the GUI to check notes and the launcher.'
echo 'This does not establish clean-system dependency acceptance.'
