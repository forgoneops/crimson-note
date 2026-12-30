#!/bin/sh
# Build with a pinned compiler, or install an explicitly selected local build.
set -eu
cd -P "$(dirname "$0")"
version=0.0.28
mode=${1:-build}
case "$mode" in build|--ci|--from-binary) ;; *) printf 'Usage: sh install.sh [--ci|--from-binary]\n' >&2; exit 2 ;; esac
bin=${PREFIX:-"$HOME/.local"}/bin
work=$(mktemp -d "${TMPDIR:-/tmp}/crimson-install.XXXXXXXX")
stage=''
cleanup() {
    if [ -n "$stage" ]; then rm -f "$stage"; fi
    if [ -d "$work/toolchain/std-store" ]; then chmod -R u+w "$work/toolchain/std-store"; fi
    rm -rf "$work"
}
trap cleanup EXIT
trap 'exit 1' HUP INT TERM
if [ "$mode" = --from-binary ]; then
    program=./crimson-note
else
    compiler=${BLOOD:-"$HOME/.blood/bin/blood"}
    if [ ! -x "$compiler" ]; then compiler=$(command -v blood || true); fi
    case "$("$compiler" --version 2>/dev/null || true)" in
        "blood $version "*|"blood $version") ;;
        *)
            case "$(uname -sm)" in
                'Linux x86_64') platform=linux-x86_64; digest=6722f48ec0407017595c0539682077132385607710f1657e3766884a6483365b ;;
                'Linux aarch64') platform=linux-arm64; digest=657610f36a2c0b04148a651f2f1308f58ef304e11f2991a4b7e0ad2207db1bce ;;
                'Darwin arm64') platform=macos-arm64; digest=67037f4b13d6e8eacfd9f320dac2a02f9f6fe393263bed06d02ba281db2d9ee1 ;;
                *) printf 'Install Blood %s first.\n' "$version" >&2; exit 1 ;;
            esac
            url="https://github.com/anomalyco/blood/releases/download/v$version/blood-$version-$platform.tar.gz"
            curl -fsSL --proto '=https' --proto-redir '=https' "$url" -o "$work/archive"
            (cd "$work"; if command -v sha256sum >/dev/null; then
                printf '%s  archive\n' "$digest" | sha256sum -c -
            else
                printf '%s  archive\n' "$digest" | shasum -a 256 -c -
            fi)
            mkdir "$work/toolchain"
            tar xzf "$work/archive" -C "$work/toolchain"
            compiler="$work/toolchain/blood"
            ;;
    esac
    "$compiler" --version
    if [ "$mode" = --ci ]; then
        "$compiler" check
        "$compiler" lint
        "$compiler" lint --dead --entry crimson_note.main
        "$compiler" test
    fi
    program="$work/crimson-note"
    "$compiler" build -o "$program"
fi
[ "$("$program" version)" = 'CrimsonNote 3.1.0' ] || { printf 'Unexpected binary version.\n' >&2; exit 1; }
if [ "$mode" = --ci ]; then exit 0; fi
mkdir -p "$bin"
stage=$(mktemp "$bin/.crimson-note.XXXXXXXX")
cp "$program" "$stage"
chmod 755 "$stage"
[ ! -d "$bin/crimson-note" ] || exit 1
mv -f "$stage" "$bin/crimson-note"
stage=''
printf 'Installed %s/crimson-note\nLaunch: %s/crimson-note serve\nMCP command: %s/crimson-note mcp\n' "$bin" "$bin" "$bin"
