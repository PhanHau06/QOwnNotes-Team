#!/usr/bin/env bash
# Run only in the disposable Ubuntu 20.04 Docker acceptance container.
set -euo pipefail
test -f /.dockerenv
[[ "$(id -u)" == 0 ]]
[[ "$(. /etc/os-release; echo "$VERSION_ID")" == 20.04 ]]
test -f /tmp/team3.deb
trap 'result=$?; printf "\nCLEAN_UBUNTU_RESULT=%s\n" "$result"' EXIT
date -u --iso-8601=seconds
cat /etc/os-release
for tool in gcc g++ qmake; do
    if command -v "$tool" >/dev/null; then echo "Unexpected build tool: $tool"; exit 1; fi
done
echo NO_BUILD_TOOLCHAIN=PASS
sha256sum /tmp/team3.deb
export DEBIAN_FRONTEND=noninteractive
apt-get -o Acquire::Retries=1 -o Acquire::http::Timeout=25 update
apt-get install -y --no-install-recommends /tmp/team3.deb
[[ "$(dpkg-query -W -f='${Version}' qownnotes-team)" == 24.12.7+team3 ]]
dpkg --audit
ldd /usr/bin/QOwnNotes | tee /tmp/qownnotes-ldd.txt
if grep -q 'not found' /tmp/qownnotes-ldd.txt; then exit 1; fi
QT_QPA_PLATFORM=offscreen /usr/bin/QOwnNotes --version
mkdir -p /tmp/qownnotes-check/config /tmp/qownnotes-check/data /tmp/qownnotes-check/cache
set +e
XDG_CONFIG_HOME=/tmp/qownnotes-check/config XDG_DATA_HOME=/tmp/qownnotes-check/data \
    XDG_CACHE_HOME=/tmp/qownnotes-check/cache QT_QPA_PLATFORM=offscreen \
    timeout 8 /usr/bin/QOwnNotes --allow-multiple-instances > /tmp/qownnotes-gui.log 2>&1
gui_result=$?
set -e
cat /tmp/qownnotes-gui.log
[[ "$gui_result" == 124 ]]
grep '^interfaceLanguage=en$' /tmp/qownnotes-check/config/PBE/QOwnNotes.conf
echo OFFSCREEN_STARTUP_AND_ENGLISH_DEFAULT=PASS
apt-get remove -y qownnotes-team
test ! -e /usr/bin/QOwnNotes
apt-get install -y --no-install-recommends /tmp/team3.deb
QT_QPA_PLATFORM=offscreen /usr/bin/QOwnNotes --version
for tool in gcc g++ qmake; do
    if command -v "$tool" >/dev/null; then echo "Unexpected build tool: $tool"; exit 1; fi
done
echo 'CLEAN UBUNTU DEPENDENCY AND PACKAGE LIFECYCLE PASSED'
echo 'Container checks complement the interactive desktop tests on the Ubuntu VM.'
