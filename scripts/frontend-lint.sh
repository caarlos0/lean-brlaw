#!/bin/sh
set -eu

usage() {
  printf 'Usage: %s --check|--write\n' "$0" >&2
  exit 2
}

[ "$#" -eq 1 ] || usage

case "$1" in
  --check)
    find scripts/site -type f -name '*.js' -exec sh -c 'for file do node --check "$file" || exit; done' sh {} +
    ;;
  --write)
    ;;
  *)
    usage
    ;;
esac

exec npx --yes prettier@3.10.2 "$1" 'scripts/site/**/*.{html,css,js}'
