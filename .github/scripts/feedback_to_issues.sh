#!/usr/bin/env bash
# Opens a GitHub issue labeled `feedback` for each new in-app feedback report
# in Sentry. A Claude scheduled task starts on `issues.opened` with that label
# and fixes the report, so this script is the only part that polls, and it
# costs no tokens.
#
# The issue holds the Sentry title and link only: the repository is public,
# and the full report (message, screenshot, recipe.json) stays in Sentry.
#
# Needs: SENTRY_AUTH_TOKEN (event:read), GH_TOKEN (issues: write),
# GITHUB_REPOSITORY. Reads feedback first seen in the last LOOKBACK (Sentry
# relative time, default 1d); the hidden marker in each issue body keeps a
# report from being filed twice.
set -euo pipefail

org="tytaniumdev"
project_id="4512426129686528"
lookback="${LOOKBACK:-1d}"
label="feedback"

sentry_issues="$(
  curl --fail --silent --show-error --retry 3 --retry-all-errors \
    --header "Authorization: Bearer ${SENTRY_AUTH_TOKEN}" \
    --get "https://us.sentry.io/api/0/organizations/${org}/issues/" \
    --data-urlencode "project=${project_id}" \
    --data-urlencode "query=issue.category:feedback is:unresolved firstSeen:-${lookback}" \
    --data-urlencode "sort=date" \
    --data-urlencode "limit=25"
)"

# Every report this repository already has an issue for, open or closed.
filed="$(
  gh api "repos/${GITHUB_REPOSITORY}/issues?labels=${label}&state=all&per_page=100" \
    --jq '.[].body // ""' | grep -o 'sentry-feedback:[A-Z0-9-]*' || true
)"

count="$(jq 'length' <<<"${sentry_issues}")"
created=0
for i in $(seq 0 $((count - 1))); do
  short_id="$(jq -r ".[$i].shortId" <<<"${sentry_issues}")"
  if grep -qx "sentry-feedback:${short_id}" <<<"${filed}"; then
    continue
  fi
  title="$(jq -r ".[$i].title | sub(\"^User Feedback: \"; \"\")" <<<"${sentry_issues}")"
  link="$(jq -r ".[$i].permalink" <<<"${sentry_issues}")"
  body="$(
    cat <<EOF
New in-app feedback: [${short_id}](${link}).

The message, screenshot, and recipe are in Sentry. A Claude thread picks this up and fixes it.

<!-- sentry-feedback:${short_id} -->
EOF
  )"
  gh api "repos/${GITHUB_REPOSITORY}/issues" \
    --raw-field "title=Feedback: ${title}" \
    --raw-field "body=${body}" \
    --raw-field "labels[]=${label}" \
    --jq '"Opened #\(.number) for '"${short_id}"'"'
  created=$((created + 1))
done

echo "${count} recent feedback report(s), ${created} new issue(s)."
