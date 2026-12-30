#!/usr/bin/env bash
# Build the provider from source and check every example against it.
# Usage: scripts/validate.sh <provider source folder>
# Nothing is planned or ordered, and no token is needed.
set -euo pipefail

src=$(cd "${1:?usage: scripts/validate.sh <provider source folder>}" && pwd)
root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

terraform fmt -check -recursive -diff "$root/examples"

# A local mirror, so "terraform init" works before the provider is published.
plugin="$work/mirror/registry.terraform.io/vps-gb/vpsgb/0.1.0/$(go env GOOS)_$(go env GOARCH)"
mkdir -p "$plugin" "$work/cache"
(cd "$src" && go build -o "$plugin/terraform-provider-vpsgb_v0.1.0" .)
cat > "$work/terraformrc" <<EOF
provider_installation {
  filesystem_mirror {
    path    = "$work/mirror"
    include = ["vps-gb/vpsgb"]
  }
  direct {
    exclude = ["vps-gb/vpsgb"]
  }
}
EOF
export TF_CLI_CONFIG_FILE="$work/terraformrc" TF_IN_AUTOMATION=1

check() {
  local name out
  name=$(basename "$1")
  cp -r "$1" "$work/$name"
  rm -rf "$work/$name/.terraform" "$work/$name/.terraform.lock.hcl"
  if out=$(cd "$work/$name" && terraform init -backend=false -input=false -no-color 2>&1 && terraform validate -no-color 2>&1); then
    echo "ok    $name"
  else
    echo "FAIL  $name"
    echo "$out"
    return 1
  fi
}

pids=()
for dir in "$root"/examples/*/; do
  check "$dir" &
  pids+=($!)
done
rc=0
for pid in "${pids[@]}"; do wait "$pid" || rc=1; done
exit $rc
