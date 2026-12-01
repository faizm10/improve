#!/usr/bin/env bash
set -euo pipefail

repository=${1:?Usage: collect-traffic.sh OWNER/REPO}

clones=$(gh api "repos/$repository/traffic/clones")
views=$(gh api "repos/$repository/traffic/views")

jq -ne \
  --arg date "$(date -u +%F)" \
  --argjson clones "$clones" \
  --argjson views "$views" '
    def traffic($daily):
      if (.count | type) == "number" and (.uniques | type) == "number" and ($daily | type) == "array"
      then {count, uniques, daily: [$daily[] | {timestamp, count, uniques}]}
      else error("Unexpected GitHub traffic response")
      end;

    {
      snapshot_date_utc: $date,
      clones: ($clones | traffic(.clones)),
      views: ($views | traffic(.views))
    }
  '
