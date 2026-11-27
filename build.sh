#!/usr/bin/env bash
set -euo pipefail

if (( $# == 0 )); then
    set -- --nosign
fi

project_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
app_version=$(sed -n 's/^version=//p' "$project_dir/tailscale/manifest")
core_version=1.104.7
core_sha256=e56693ff74a64f2591b7e819c280635a100aae1ddfb0ef058fcd052b7cd8d16c
archive_dir="tailscale_${core_version}_amd64"

if ! fnpack_bin=$(command -v "${FNPACK_BIN:-fnpack}"); then
    printf '%s\n' '找不到 fnpack。请将飞牛官方 fnpack 加入 PATH，或用 FNPACK_BIN 指定路径。' >&2
    exit 1
fi
case "$fnpack_bin" in
    /*) ;;
    *) fnpack_bin="$PWD/$fnpack_bin" ;;
esac

stage=$(mktemp -d "${TMPDIR:-/tmp}/tailscale-fnos.XXXXXX")
trap 'rm -rf -- "$stage"' EXIT
cp -R "$project_dir/tailscale" "$stage/tailscale"

archive="$stage/$archive_dir.tgz"
curl --fail --silent --show-error --location --retry 2 \
    --output "$archive" "https://pkgs.tailscale.com/stable/$archive_dir.tgz"
if command -v sha256sum >/dev/null 2>&1; then
    actual_sha256=$(sha256sum < "$archive" | awk '{print $1}')
else
    actual_sha256=$(shasum -a 256 < "$archive" | awk '{print $1}')
fi
if [[ "$actual_sha256" != "$core_sha256" ]]; then
    printf 'Tailscale %s 下载包的 SHA-256 校验失败。\n' "$core_version" >&2
    exit 1
fi

tar -xzf "$archive" -C "$stage" "$archive_dir/tailscale" "$archive_dir/tailscaled"
install -m 755 "$stage/$archive_dir/tailscale" "$stage/$archive_dir/tailscaled" \
    "$stage/tailscale/app/server/"
chmod +x "$stage/tailscale/cmd/"* "$stage/tailscale/app/ui/index.cgi"

(
    cd -- "$stage"
    "$fnpack_bin" build --directory tailscale "$@"
)
if [[ ! -s "$stage/tailscale.fpk" ]]; then
    printf '%s\n' 'fnpack 没有生成 tailscale.fpk。' >&2
    exit 1
fi
output="$project_dir/dist/tailscale-$app_version-x86.fpk"
mkdir -p -- "$project_dir/dist"
install -m 644 "$stage/tailscale.fpk" "$output"
printf '安装包：%s\n' "$output"
