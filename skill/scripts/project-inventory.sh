#!/bin/sh
# project-inventory.sh: find leads for a read-only assessment of a project.
#
# Usage: project-inventory.sh [project directory]   (default: the current one)
#
# The last section sets what the code does beside what the project's legal
# documents say, so that what they leave out can be seen.
#
# Every line of evidence is path:line, relative to the project. Tests,
# fixtures, tooling, build output and dependencies are left out, because they
# are full of placeholder hosts. Legal documents are left out of every search but the
# last, because a document being checked is not evidence of what the code does.
set -eu

# Bytes, not characters: every tool then agrees, on every system, and text in
# any encoding passes through. Lines are shortened only at a space, which is
# never part of a longer character, so nothing is cut in half.
LC_ALL=C
export LC_ALL

project=${1:-.}
if [ ! -d "$project" ]; then
  echo "Not a directory: $project" >&2
  exit 1
fi
cd -- "$project"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT HUP INT TERM

# Include non-ignored work in progress. Keep private ignored files out of scope.
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git -c core.quotePath=false ls-files --cached > "$work/paths"
  git -c core.quotePath=false ls-files --others --exclude-standard > "$work/untracked"
  cat "$work/untracked" >> "$work/paths"
  scope="Git tracked and non-ignored untracked files"
else
  find . -type f > "$work/paths"
  sed 's#^\./##' "$work/paths" > "$work/relative"
  mv "$work/relative" "$work/paths"
  scope="filesystem files without Git ignore filtering"
fi

# Line-oriented tools cannot process Git-quoted paths. Skip missing files,
# symlinks and submodule directories rather than reading through them.
: > "$work/skipped"
while IFS= read -r path; do
  case "$path" in
    \"*|-*) printf '%s\n' "$path" >> "$work/skipped"; continue ;;
  esac
  if [ -f "$path" ] && [ ! -L "$path" ]; then
    printf '%s\n' "$path"
  else
    printf '%s\n' "$path" >> "$work/skipped"
  fi
done < "$work/paths" > "$work/all"

skip='(^|/)(node_modules|dist|build|out|coverage|vendor|target|\.git|test|tests|__tests__|e2e|fixtures|vectors|test-results|playwright-report)/|\.(test|spec|bench)\.[a-z]+$|(^|/)(package-lock\.json|yarn\.lock|pnpm-lock\.yaml|Cargo\.lock)$'
legal='(^|/)((legal|privacy|terms|report)/.*|(legal|privacy|terms|report)([-_.][^/]*)?)\.(md|mdx|html?|txt)$'
source='\.(ts|tsx|js|jsx|mjs|cjs|html|vue|svelte|kt|kts|swift|py|rs|go|java|rb|php)$'
config='\.(ya?ml|toml|conf|service|timer|env\.example|json)$|(^|/)(Caddyfile|Dockerfile|nginx)[^/]*$'

grep -Ev "$skip" "$work/all" > "$work/product" || true
grep -Ei "$legal" "$work/product" > "$work/documents" || true
grep -Eiv "$legal" "$work/product" > "$work/kept" || true
# Tooling and continuous integration name hosts the product never contacts.
tooling='(^|/)(scripts|tools|bench|benchmarks|examples|\.github|\.circleci|\.gitlab)/'
grep -E "$source" "$work/kept" | grep -Ev "$tooling" > "$work/source" || true
grep -E "$source|$config" "$work/kept" | grep -Ev "$tooling" > "$work/code" || true

# search <file list> <pattern> [grep flags]: matches as path:line:text.
search() {
  list=$1; pattern=$2; flags=${3:-}
  [ -s "$list" ] || return 0
  # shellcheck disable=SC2086
  tr '\n' '\0' < "$list" | xargs -0 grep -nE $flags -- "$pattern" /dev/null 2>>"$work/errors" || true
}

# Only abbreviate the display. All downstream checks use the full lists.
preview() {
  if [ ! -s "$1" ]; then none; return; fi
  awk -v limit="$2" 'NR <= limit { print }
    END { if (NR > limit) printf "(%d more matches omitted from display)\n", NR - limit }' "$1"
}
: > "$work/errors"
finish() {
  if [ -s "$work/errors" ]; then
    echo "Incomplete search. Some files could not be searched:"
    head -n 5 "$work/errors"
    exit 1
  fi
}

# clip <n>: shorten each line to about n bytes, at a space.
clip() {
  awk -v n="$1" '{
    if (length($0) <= n) { print; next }
    line = substr($0, 1, n); sub(/ [^ ]*$/, "", line); print line " ..."
  }'
}

heading() { printf '\n## %s\n\n' "$1"; }
none() { echo "(none found)"; }

echo "# Project inventory"
echo
echo "Project: $(basename "$(pwd -P)")"
echo "Scope: $scope"
if [ -s "$work/untracked" ]; then
  echo "Untracked paths before filtering. Verify release inclusion:"
  preview "$work/untracked" 10
fi
echo "Code/config candidates: $(wc -l < "$work/code" | tr -d ' ') of $(wc -l < "$work/all" | tr -d ' ') regular files"
echo "Partial search by file type, path and text pattern. Verify every lead."
echo "Excludes tests, tooling, dependencies, build output and lock files."
echo "Legal copy is checked separately. Computed URLs, other languages and live settings may be missed."
if [ -s "$work/skipped" ]; then
  echo "Skipped missing, linked or unsupported paths:"
  preview "$work/skipped" 10
fi

heading "1. Hosts named in code and config"
echo "URL candidates including links and examples. Host, times named, first place"
echo "(the first that is not a comment, where there is one)."
echo
search "$work/code" '(wss?|https?)://|(stuns?|turns?):' -i \
  | awk '
      {
        split($0, head, ":")
        where = head[1] ":" head[2]
        text = $0; sub(/^[^:]*:[^:]*:/, "", text)
        comment = (text ~ /^[ \t]*(\/\/|\/\*|\*|#|<!--)/)
        text = tolower(text)
        while (match(text, /((wss?|https?):\/\/|(stuns?|turns?):)([a-z0-9_-]+(\.[a-z0-9_-]+)+|\[[0-9a-f:]+\])/)) {
          host = substr(text, RSTART, RLENGTH)
          text = substr(text, RSTART + RLENGTH)
          sub(/^[a-z]+:\/\//, "", host); sub(/^(stuns?|turns?):/, "", host)
          if (!(host in first)) { first[host] = where; incomment[host] = comment; order[++n] = host }
          else if (incomment[host] && !comment) { first[host] = where; incomment[host] = 0 }
          count[host]++
        }
      }
      END { for (i = 1; i <= n; i++) printf "%s\t%d\t%s\n", order[i], count[order[i]], first[order[i]] }
    ' > "$work/hosts"
if [ -s "$work/hosts" ]; then sort "$work/hosts"; else none; fi

heading "2. Hosts built at run time"
echo "Addresses assembled from a variable. The host depends on data; read each one."
echo
search "$work/source" '(wss?|https?)://\$\{|(wss?|https?)://["'"'"'] *\+' | clip 200 > "$work/dynamic"
preview "$work/dynamic" 40

heading "3. What could be deployed"
echo "Present is not deployed. These show what the operator may run."
echo
grep -E '(^|/)(deploy|infra|ops|server|docker|k8s|helm|terraform)/|(^|/)(Caddyfile|Dockerfile|docker-compose|nginx)[^/]*$|\.(service|timer)$' "$work/kept" > "$work/deploy" || true
preview "$work/deploy" 80
echo
echo "Possible proxy routes. Verify which configuration is deployed and who controls each service:"
echo
search "$work/deploy" '^[[:space:]]*(reverse_proxy|proxy_pass|ProxyPass)[[:space:]]|^[[:space:]]*(handle|handle_path|route|location)[[:space:]]+[^{#]*/[A-Za-z][^{]*[{]' \
  | clip 200 > "$work/fronted"
preview "$work/fronted" 30
echo
echo "Possible calls on the app's own origin:"
echo "Check routing and backend ownership for the relevant deployment."
echo
search "$work/source" "(fetch|fetchImpl|WebSocket|EventSource|new URL)\\([[:space:]]*['\"\`]/[A-Za-z][A-Za-z0-9/_.?&=%#-]*['\"\`]|(ENDPOINT|_URL|_PATH)[A-Za-z_]*(:[^=]*)?[[:space:]]*=[[:space:]]*['\"]/[A-Za-z][A-Za-z0-9/_.?&=%#-]*['\"]" \
  | clip 200 > "$work/sameorigin"
preview "$work/sameorigin" 30
echo
echo "Access policy leads. Missing matches leave access unverified:"
echo
search "$work/deploy" 'unauthenticated|not authenticated|no authentication|without auth|allow-?list|white-?list|allowed[_-]?(pubkeys|users|origins|keys)|invite[- ]only|members only|(from|by|to) (anyone|anybody)|(anyone|anybody) who|open to (the public|all)' -i \
  | clip 200 > "$work/access"
preview "$work/access" 30

heading "4. Dependencies to check for data sharing or payments"
grep -E '(^|/)package\.json$|(^|/)(requirements\.txt|pyproject\.toml|Cargo\.toml|go\.mod|build\.gradle(\.kts)?|Podfile|Gemfile)$' "$work/kept" > "$work/manifests" || true
search "$work/manifests" 'anthropic|openai|ollama|mistral|cohere|gemini|whisper|sentry|posthog|mixpanel|segment|amplitude|plausible|firebase|google-analytics|gtag|datadog|bugsnag|stripe|paypal|braintree|lnurl|bolt11|webln|l402|lightning' -i \
  > "$work/deps"
if [ -s "$work/deps" ]; then clip 200 < "$work/deps"; else none; fi

heading "5. Money"
echo "Files and folders named for payment. A kit that is present may not be switched on."
echo
grep -Ei '(^|/)[^/]*(l402|lightning|invoice|payment|billing|checkout|subscription|pricing|donat|stripe|paypal)[^/]*(/|$)' "$work/kept" > "$work/money" || true
preview "$work/money" 30
echo
echo "Payment addresses named in code:"
echo
search "$work/code" '[A-Za-z0-9._-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}' \
  | grep -Ei 'lightning|lnurl|lud16|donat|tips?[^a-z]|zap|payee|pay to' | clip 200 > "$work/payees" || true
preview "$work/payees" 10

heading "6. Possible references to content keys"
echo "Verify the holder, usable key, deployment and conversations. A match alone cannot establish who can read content."
grep -E '(^|/)(deploy|infra|ops|server)/' "$work/kept" > "$work/ops" || true
sort -u "$work/ops" "$work/code" > "$work/keyfiles"
search "$work/keyfiles" '(room|content|traffic|message|media|file)[ _-]*\*?(key|secret)' -i | clip 220 > "$work/keylines"
preview "$work/keylines" 35

heading "7. Agents, bots and transcription"
echo "Check for calls to a model or transcriber and identify any data sent."
echo
search "$work/source" 'messages\.create|chat\.completions|/api/chat|/api/generate|/v1/messages|/v1/chat|/transcribe|speech[- ]to[- ]text' -i \
  | clip 200 > "$work/agents"
preview "$work/agents" 20

heading "8. Stored on the device"
for api in localStorage sessionStorage indexedDB 'document\.cookie' SharedPreferences UserDefaults; do
  found=$(search "$work/source" "$api" | wc -l | tr -d ' ')
  [ "$found" -gt 0 ] && printf '%s\t%s uses\t%s\n' "$api" "$found" "$(search "$work/source" "$api" | sed -n '1p' | cut -d: -f1,2)"
done > "$work/storage"
if [ -s "$work/storage" ]; then cat "$work/storage"; else none; fi

heading "9. Analytics and tracking in code"
search "$work/source" '\b(gtag|posthog|mixpanel|plausible|sentry|amplitude)\b *[.(]|google-analytics\.com|googletagmanager' -i \
  | clip 200 > "$work/tracking"
preview "$work/tracking" 20

heading "10. Accounts and age"
search "$work/source" 'sign ?up|create (an )?account|date of birth|birthdate|age (gate|check|verif)|minimum age|(over|under) 1[368]|years old' -i \
  | clip 200 > "$work/age"
preview "$work/age" 20

heading "11. Finding other people and their content"
echo "Check for discovery of users or content and separately for search across sites or databases."
echo
search "$work/source" 'trending|recommended for you|(room|user|people|member|public) directory|(discover|browse) (rooms|people|users|channels)|search (for )?(users|people|rooms)' -i \
  | clip 200 > "$work/discovery"
preview "$work/discovery" 20

heading "12. Repository dates"
echo "History only. Establish launch and entry into scope from operational evidence."
if git rev-parse --verify HEAD >/dev/null 2>&1; then
  echo "First commit:        $(git log --reverse --format='%ad %s' --date=short | head -n 1)"
  first_deploy=$(git log --reverse --format='%ad %s' --date=short -- deploy infra ops 2>/dev/null | head -n 1)
  echo "First deploy/infra/ops path change: ${first_deploy:-(none found)}"
  first_tag=$(git for-each-ref --sort=creatordate --format='%(creatordate:short) %(refname:short)' refs/tags | head -n 1)
  echo "First tag:           ${first_tag:-(none found)}"
else
  echo "(no Git history available)"
fi

heading "13. Legal documents already here"
echo "Listed so they can be checked. They are not evidence for anything above."
echo
archive='(^|/)(archive|archives|archived)/'
grep -Ei "$archive" "$work/documents" > "$work/archive" || true
grep -Eiv "$archive" "$work/documents" > "$work/legal" || true
if [ -s "$work/archive" ]; then
  echo "Archived paths excluded from counts and cross-checks. Verify which versions are current:"
  preview "$work/archive" 10
fi
echo "Candidate current documents:"
if [ -s "$work/legal" ]; then
  cat "$work/legal"
  echo
  echo "Open markers:"
  for marker in DECISION INPUT 'LEGAL REVIEW' UNVERIFIED 'OWNER TO DO'; do
    found=$(search "$work/legal" "\[$marker" -o | wc -l | tr -d ' ')
    printf '  [%s\t%s\n' "$marker]" "$found"
  done
  echo
  echo "Who the documents say runs it:"
  search "$work/legal" '\b(run by|operated by|provided by|controller)\b' -i | clip 200 > "$work/identity"
  preview "$work/identity" 8
else
  none
fi

heading "14. Cross-check: what the legal documents do not say"
if [ ! -s "$work/legal" ]; then
  echo "(no legal documents to check)"
  finish
  exit 0
fi
tr '\n' '\0' < "$work/legal" | xargs -0 cat 2>>"$work/errors" | tr '[:upper:]' '[:lower:]' > "$work/said"

says() { grep -Eq -- "$1" "$work/said"; }
quote() { search "$work/legal" "$1" -i | clip 200; }

echo "Host strings absent from the candidate documents. Verify actual requests and disclosures by purpose:"
echo
cut -f1 "$work/hosts" 2>/dev/null | sort -u | while IFS= read -r host; do
  [ -n "$host" ] || continue
  grep -Fq -- "$host" "$work/said" || printf '  %s\t%s\n' "$host" "$(awk -F'\t' -v h="$host" '$1 == h { print $3; exit }' "$work/hosts")"
done > "$work/unnamed"
if [ -s "$work/unnamed" ]; then cat "$work/unnamed"; else echo "  (no unmatched host strings found)"; fi

if [ -s "$work/dynamic" ]; then
  echo
  echo "Addresses built at run time (section 2) cannot be matched by name. For each,"
  echo "find what the documents say about that kind of request."
fi

echo
echo "Providers from section 4 that no legal document names:"
echo
for vendor in anthropic openai ollama mistral cohere gemini whisper sentry posthog mixpanel segment amplitude plausible firebase datadog bugsnag stripe paypal; do
  grep -qi -- "$vendor" "$work/deps" 2>/dev/null || continue
  says "$vendor" || echo "  $vendor"
done > "$work/vendors"
if [ -s "$work/vendors" ]; then cat "$work/vendors"; else echo "  (none)"; fi

echo
echo "Claims that content cannot be read. Test each against section 6:"
echo
# A paragraph at a time, because a claim often breaks across two lines.
while IFS= read -r file; do
  awk -v file="$file" '
    function flush(    low, from, text) {
      if (para == "") return
      low = tolower(para)
      if (match(low, /(cannot|can not|unable to) (read|see|view|decrypt|open)|(do not|does not|never) (hold|see|read)s?|no plaintext/)) {
        from = RSTART > 60 ? RSTART - 60 : 1
        while (from > 1 && substr(para, from - 1, 1) != " ") from++
        text = substr(para, from, 200)
        if (length(para) - from + 1 > 200) sub(/ [^ ]*$/, " ...", text)
        printf "%s:%d:%s\n", file, start, text
      }
      para = ""
    }
    /^[ \t]*$/ { flush(); next }
    { line = $0; sub(/^[ \t>*-]+/, "", line); if (para == "") start = NR; para = para (para == "" ? "" : " ") line }
    END { flush() }
  ' "$file"
done < "$work/legal" > "$work/claims"
preview "$work/claims" 12

if [ -s "$work/agents" ] || grep -Eqi 'anthropic|openai|ollama|mistral|cohere|gemini|whisper' "$work/deps" 2>/dev/null; then
  echo
  echo "Agents, models and transcription (section 7). What the documents say:"
  echo
  quote 'transcri|model provider|language model|\bagents?\b|\bbots?\b' > "$work/agentsaid"
  if [ -s "$work/agentsaid" ]; then preview "$work/agentsaid" 6; else echo "  (nothing)"; fi
fi

if [ -s "$work/storage" ]; then
  echo
  echo "What is kept on the device (section 8). What the documents say:"
  echo
  quote 'local ?storage|session ?storage|indexeddb|on (your|the|this) device|in (your|the|this) browser|cookies?' > "$work/storagesaid"
  if [ -s "$work/storagesaid" ]; then preview "$work/storagesaid" 6; else echo "  (nothing)"; fi
fi

if [ -s "$work/money" ] || [ -s "$work/payees" ] || grep -Eqi 'stripe|paypal|braintree|lnurl|bolt11|webln|l402|lightning' "$work/deps" 2>/dev/null; then
  echo
  echo "Money (section 5). What the documents say:"
  echo
  quote 'payments?|paid|donat|subscription|\bfees?\b' > "$work/moneysaid"
  if [ -s "$work/moneysaid" ]; then preview "$work/moneysaid" 6; else echo "  (nothing)"; fi
fi

finish
