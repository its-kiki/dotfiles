#!/bin/sh
set -eu
export OP_SERVICE_ACCOUNT_TOKEN="$(cat "$HOME/.config/op/kiki")"
exec "$HOME/.local/share/mise/shims/op" run --env-file="$HOME/.config/omp-telegram/op.env" -- \
  "$HOME/.local/share/mise/shims/omp-telegram" --config "$HOME/.config/omp-telegram/config.toml" "$@"
