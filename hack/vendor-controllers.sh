#!/usr/bin/env bash
set -euo pipefail

base=${1:?usage: vendor-controllers.sh <base-dir> <versions-json>}
versions=${2:?usage: vendor-controllers.sh <base-dir> <versions-json>}

alembic="$base/vendor/alembic"

if [ ! -f "$versions" ]; then
	echo "missing controller versions file: $versions" >&2
	exit 1
fi

if [ ! -s "$versions" ]; then
	exit 0
fi

has_overrides=$(
	python3 -c 'import json,sys; print("yes" if json.load(open(sys.argv[1])) else "no")' "$versions"
)

if [ "$has_overrides" = "no" ]; then
	exit 0
fi

python3 "$base/hack/patch_controller_versions.py" "$alembic/defaults.yaml" "$versions"

python3 "$base/hack/render_vendor_rows.py" "$alembic/hack/vendor.jsonnet" |
	KUSTOMIZE=kustomize "$alembic/hack/vendor.sh" "$alembic/vendor"
