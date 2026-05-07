#!/usr/bin/env bash
s=$(rpm-ostree status --json)
version=$(echo "$s" | jq -r '.deployments[] | select(.booted) | .version')
staged=$(echo "$s" | jq -r '.deployments[] | select(.staged) | .version // empty')
dot="${staged:+🔴}"
echo "${version} ${dot:-🟢}"
