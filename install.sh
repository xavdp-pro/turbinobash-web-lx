#!/bin/bash
# Install lx module into turbinobash-web (symlink, no branch in main repo)

set -euo pipefail

TB_DIR="${TB_DIR:-/var/lib/turbinobash-web}"
MODULE_SRC="$(cd "$(dirname "$0")" && pwd)/lx"
MODULE_DST="$TB_DIR/modules/lx"
OLD_LAYOUT="/root/scripts/lxc-layouts.conf"
NEW_LAYOUT="/conf/lx-layouts.conf"

log() { echo "[install-lx] $*"; }
die() { echo "[install-lx] ERROR: $*" >&2; exit 1; }

[ "$(id -u)" = 0 ] || die "run as root"
[ -d "$TB_DIR/modules/module" ] || die "turbinobash-web not found at $TB_DIR"
[ -d "$MODULE_SRC" ] || die "module source missing: $MODULE_SRC"

mkdir -p /conf /lxcs

if [ -f "$OLD_LAYOUT" ] && [ ! -f "$NEW_LAYOUT" ]; then
	log "migrating $OLD_LAYOUT -> $NEW_LAYOUT"
	cp -a "$OLD_LAYOUT" "$NEW_LAYOUT"
elif [ ! -f "$NEW_LAYOUT" ]; then
	log "creating $NEW_LAYOUT"
	cat >"$NEW_LAYOUT" <<'EOF'
# LXC app registry — container|app_name|description
# Host: /lxcs/<container>/<app> -> container /apps/<app>/app
EOF
fi

if [ -L "$MODULE_DST" ]; then
	rm -f "$MODULE_DST"
elif [ -d "$MODULE_DST" ] && [ ! -L "$MODULE_DST" ]; then
	log "backing up existing $MODULE_DST -> ${MODULE_DST}.bak"
	mv "$MODULE_DST" "${MODULE_DST}.bak.$(date +%s)"
fi

ln -sfn "$MODULE_SRC" "$MODULE_DST"
log "linked $MODULE_DST -> $MODULE_SRC"

# Optional: keep /bin/lx as shortcut to tb lx
if [ ! -x /bin/lx ] || grep -q 'sync-lxc-links' /bin/lx 2>/dev/null; then
	cat >/bin/lx <<EOF
#!/bin/bash
exec /bin/tb lx "\$@"
EOF
	chmod 755 /bin/lx
	log "updated /bin/lx -> tb lx"
fi

log "done — try: tb lx list"
log "         tb lx sudo/sync"

exit 0
