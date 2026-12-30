#!/usr/bin/env bash
# Copy a film into a Bloodshot checkout and compile it: ./build.sh <film> <path-to-bloodshot>
set -euo pipefail
film="${1:?usage: ./build.sh <film> <path-to-bloodshot>}"
checkout="${2:?usage: ./build.sh <film> <path-to-bloodshot>}"
here="$(cd "$(dirname "$0")" && pwd)"
src="$here/films/$film/$film.blood"
[[ -f "$src" ]] || { echo "no film at $src" >&2; exit 1; }
[[ -x "$checkout/scripts/bloodshot" ]] || { echo "$checkout is not a Bloodshot checkout" >&2; exit 1; }
cp "$src" "$checkout/src/examples/flagship/$film.blood"
cd "$checkout" && ./scripts/bloodshot build "$film"
echo "built: $checkout/target/$film"
