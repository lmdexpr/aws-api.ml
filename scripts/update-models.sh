#!/usr/bin/env bash
# Re-fetches the vendored Smithy models and prints the upstream commit they come from. Review the
# diff, then regenerate the packages as described in smithy/README.md.
set -euo pipefail

cd "$(dirname "$0")/../smithy/models"

repo=aws/api-models-aws
# Every model is read from the same commit.
commit=$(git ls-remote "https://github.com/$repo" HEAD | cut -f1)

fetch() {
  curl -sSf -o "$1" "https://raw.githubusercontent.com/$repo/$commit/models/$2"
}

fetch dynamodb.json dynamodb/service/2012-08-10/dynamodb-2012-08-10.json
fetch kms.json kms/service/2014-11-01/kms-2014-11-01.json
fetch logs.json cloudwatch-logs/service/2014-03-28/cloudwatch-logs-2014-03-28.json
fetch ssm.json ssm/service/2014-11-06/ssm-2014-11-06.json

printf '%s@%s\n' "$repo" "$commit"
