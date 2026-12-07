#!/usr/bin/env bash
# slop-scan.sh: list slop candidates in UI files, grouped by signal ID.
#
# Usage: slop-scan.sh [path ...]
#   With no paths, scans files changed against HEAD plus untracked files.
#   A directory path scans the UI files under it (gitignored files skipped),
#   so `slop-scan.sh .` audits a whole project.
#
# Every hit is a candidate for judgement, not a verdict. Look each ID up in
# references/slop.md. The script always exits 0.

set -uo pipefail

if ! command -v rg >/dev/null 2>&1; then
  echo "slop-scan: ripgrep (rg) is not on PATH, so NO signal was checked."
  echo "slop-scan: install ripgrep, or check every signal in references/slop.md by hand."
  exit 0
fi

UI_FILE='\.(tsx|jsx|ts|js|mjs|cjs|vue|svelte|astro|html?|css|scss|sass|less|mdx|json|swift|kt|dart|erb|twig|hbs|php)$'
LOCKFILE='(^|/)(package-lock\.json|pnpm-lock\.yaml|yarn\.lock|bun\.lockb?|composer\.lock)$|\.min\.(js|css)$'

collect() {
  if [ "$#" -gt 0 ]; then
    for p in "$@"; do
      if [ -d "$p" ]; then rg --files "$p"; elif [ -f "$p" ]; then printf '%s\n' "$p"; fi
    done
  else
    if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
      echo "slop-scan: not in a git repository; pass the paths to scan." >&2
      return
    fi
    local top
    top=$(git rev-parse --show-toplevel)
    {
      git diff --name-only --diff-filter=d HEAD 2>/dev/null
      git ls-files --others --exclude-standard
    } | sort -u | while IFS= read -r f; do
      [ -f "$top/$f" ] && printf '%s\n' "$top/$f"
    done
  fi
}

mapfile -t FILES < <(collect "$@" | rg "$UI_FILE" | rg -v "$LOCKFILE")

if [ "${#FILES[@]}" -eq 0 ]; then
  echo "slop-scan: no UI files to scan."
  exit 0
fi

echo "slop-scan: ${#FILES[@]} file(s) scanned with $(rg --version | head -n 1)."
FOUND=()
ERRS=()
MAX_LINES=40
ERRF=$(mktemp)
trap 'rm -f "$ERRF"' EXIT

# scan ID RG-ARGS...: run rg over the files into OUT. A ripgrep error (exit 2,
# such as a pattern this rg version rejects) is recorded in ERRS, so a check
# that could not run is reported rather than read as "no hits".
scan() {
  local id=$1
  shift
  OUT=$(rg -n -H --no-heading --max-columns 240 --max-columns-preview "$@" -- "${FILES[@]}" 2>"$ERRF")
  if [ $? -eq 2 ]; then ERRS+=("$id: $(head -n 1 "$ERRF")"); fi
}

emit() { # id, title, output
  [ -z "$3" ] && return
  FOUND+=("$1")
  local n
  n=$(printf '%s\n' "$3" | wc -l)
  echo
  echo "== $1 $2 ($n) =="
  printf '%s\n' "$3" | head -n "$MAX_LINES"
  [ "$n" -gt "$MAX_LINES" ] && echo "   … $((n - MAX_LINES)) more"
}

# check ID TITLE PATTERN [rg flags...]
check() {
  local id=$1 title=$2 pattern=$3
  shift 3
  scan "$id" "$@" -e "$pattern"
  emit "$id" "$title" "$OUT"
}

# A double quote, single quote or backtick: the start of a string literal.
Q='[\x22\x27\x60]'

# ---- Copy ----
check C1 "Reassuring copy" \
  "\b(don'?t worry|rest assured|no worries|(we'?ve|we have) got you covered|(your|all) (data|information|files|privacy) (is|are|stays?|remains?) (safe|secure|private|protected)|safe (and|&) secure|nothing to worry|we take your (privacy|security)|no (sign-?up|account|credit card|login) (required|needed)|100% (free|secure|private|safe))" -i
check C2 "Hype words" \
  '\b(seamless(ly)?|effortless(ly)?|supercharge|unlock the (power|potential)|next[- ]level|game[- ]chang\w*|revolutioni[sz]e|cutting[- ]edge|blazing(ly)? fast|elevate your|empower\w*|leverage|streamline\w*|all-in-one|reimagined?)\b' -i
check C3 "Interjections and vague errors" \
  '\b(oops|whoops|uh-?oh|yikes|aw,? snap)\b|\boh no\b|something went wrong' -i
check C4 "Exclamation marks in UI text" \
  ">[^<>{}]*[A-Za-z)]![^=<>{}]*<|${Q}[^\x22\x27\x60]*[A-Za-z)]!\s*${Q}"
check C5 "please / sorry / simply / just / click here" \
  "\b(please note|simply|click here)\b|(>|${Q})[^<>\x22\x27\x60]*\b(please|sorry|just|easy|easily)\b" -i
check C6 "Emoji in UI" \
  '[\p{Extended_Pictographic}&&[^©®™‼]]'
check C7 "Over-celebratory success" \
  '\bsuccessfully\b' -i
check C8 "Filler helper text" \
  "\b(here you can|this (page|section|screen) (lets|allows) you|below you.?ll find|in order to|feel free to)\b" -i
check C9 "Template headline" \
  "\b(unlock the|supercharge your|everything you need to|made (simple|easy)|say goodbye to|your all-in-one|it'?s not just)\b" -i
check C10 "Invented social proof" \
  '(trusted|loved|used) by [0-9][0-9,.]*\s*[kKmM+]*\s*\+?\s*(users|teams|customers|developers|companies|people|businesses)|\bjoin [0-9][0-9,.]*[kKmM+]* |[0-9.]+% (uptime|faster|satisfaction)|★{3,}|testimonial' -i
check C11 "Template chrome (eyebrows, arrows, dot separators)" \
  'uppercase[^"\x27]*tracking-(wide|wider|widest|\[)|tracking-(wide|wider|widest|\[)[^"\x27]*uppercase|\s·\s|→\s*(<|["\x27\x60]|$)'
check C12 "Context leakage (stack and build words in UI text)" \
  "(>|${Q})[^<>\x22\x27\x60]*\b(built (with|using|on)|powered by|client[- ]side|server[- ]side|no mocks?|real services|web ?assembly)\b" -i

# ---- Visual ----
check V1 "Decorative gradient" \
  'bg-(gradient|linear|radial|conic)-|(linear|radial|conic)-gradient\('
check V2 "Gradient text" \
  'bg-clip-text|background-clip:\s*text|backgroundClip:\s*["\x27]text'
check V3 "Default indigo/violet accent" \
  '\b(bg|text|border|ring|from|via|to|shadow|fill|stroke|outline|decoration|accent)-(indigo|violet|purple)-[3-8]00\b|#(6366f1|4f46e5|8b5cf6|7c3aed|a855f7|9333ea|818cf8)\b' -i
check V4 "Glow, coloured halo, blurred blob" \
  'shadow-(indigo|violet|purple|fuchsia|pink|blue|cyan|sky|emerald|teal|lime|amber|rose)-\d|shadow-\[0_0_|box-shadow:\s*0(px)?\s+0(px)?\s+[1-9]\d*px|boxShadow:\s*["\x27]0(px)?\s+0(px)?\s+[1-9]|drop-shadow-\[0_0_|\bblur-(2xl|3xl)\b'
check V5 "Glassmorphism" \
  'backdrop-blur|backdrop-filter:\s*blur|backdropFilter|bg-white/(5|10|15|20)\b|border-white/(5|10|20)\b'
check V6 "Thick coloured side border" \
  'border-[lrse]-([2-9]|\[)|border-(left|right|inline-start|inline-end)(-width)?:\s*([2-9]|\d{2,})px|border(Left|Right|InlineStart|InlineEnd)(Width)?:\s*["\x27]?([2-9]|\d{2,})px'
scan V9 -e 'animate-(pulse|ping)\b'
emit V9 "Pulsing status dots (default-state badges are manual)" "$(printf '%s' "$OUT" | rg -v -i 'skeleton|loading|placeholder')"
check V10 "Second-generation default palette" \
  '#(f4f1ea|f5f0e8|faf7f2|d97757|cc785c|0b0b0b|0a0a0a)\b' -i
check V11 "Decorative backgrounds and marquees" \
  'bg-\[url|background-image:[^;]*(radial|linear)-gradient\([^;]*(1px|transparent)|\bmarquee\b|bg-(grid|dot)-' -i
check V12 "Sparkle as the AI icon" \
  '✨|\bSparkles?(Icon)?\b'

# V8: one radius on nearly everything.
radius=$(rg -o -N --no-filename '\brounded(-(none|sm|md|lg|xl|2xl|3xl|full))?\b' -- "${FILES[@]}" 2>/dev/null |
  sort | uniq -c | sort -rn |
  awk '{t+=$1; if (NR==1) {top=$1; name=$2}} END {if (t>=8 && top/t>=0.8) printf "%d of %d radius classes are %s\n", top, t, name}')
emit V8 "One radius everywhere (SaaS-card kit)" "$radius"

# ---- Layout ----
check L1 "Icon-tile feature cards" \
  'rounded-(lg|xl|2xl)[^"\x27]*\bbg-\w+-(50|100)\b[^"\x27]*\bp-[23]\b|\bp-[23]\b[^"\x27]*rounded-(lg|xl|2xl)[^"\x27]*\bbg-\w+-(50|100)\b'
check L3 "Nested cards" \
  '<Card[\s>][^\n]*<Card[\s>]|\.card\s+\.card'
check L5 "Numbered section labels" \
  '>\s*0[1-9]\.?\s*<'

# ---- Type ----
check T1 "Default display faces" \
  '\b(Space[ _]Grotesk|Geist|Plus[ _]Jakarta[ _]Sans|Fraunces|Playfair[ _]Display|Instrument[ _]Serif|DM[ _]Sans)\b'
check T2 "Giant headline or extreme tracking" \
  'text-(8xl|9xl)\b|tracking-\[-0?\.0[5-9]|tracking-\[-0?\.[1-9]|letter-spacing:\s*-0?\.(0[5-9]|[1-9])em'

# ---- Motion ----
check M1 "Entrance on every section, hover-lift on every card" \
  'whileInView|initial=\{\{\s*opacity:\s*0|data-aos|hover:-translate-y|hover:scale-1[01]\d?\b'
check M2 "Bounce or elastic easing" \
  'animate-bounce|cubic-bezier\([^)]*-|\belastic\b|easeOutBack|easeInOutBack|\bbounce\b' -i
check M3 "Infinite decorative animation" \
  'animation[^;]*\binfinite\b|repeat:\s*Infinity|@keyframes\s+\w*(shimmer|gradient|marquee|glow)\w*' -i
check M5 "transition: all, or animated layout properties" \
  'transition:\s*all\b|transition-all\b|transition:\s*(width|height|top|left|margin|padding)\b'
check M6 "Slow UI feedback" \
  'duration-(500|700|1000)\b|\b(transition|animation)(-duration)?:[^;]*\b([5-9]\d\d|\d{4,})ms|\b[1-9](\.\d+)?s\s+(ease|linear|cubic)'

# M4: animation present and no reduced-motion handling anywhere in the project.
anim=$(rg -l -e '@keyframes|animation:|transition:|\banimate-|transition-|whileInView|motion\.' -- "${FILES[@]}" 2>/dev/null | head -n 5)
if [ -n "$anim" ]; then
  root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
  if ! rg -q -e 'prefers-reduced-motion|motion-reduce:|motion-safe:|useReducedMotion|reducedMotion|MotionConfig' "$root" 2>/dev/null; then
    emit M4 "No reduced-motion path" "Animation in:
$anim
and no prefers-reduced-motion handling anywhere under $root"
  fi
fi

# ---- Accessibility ----
scan A1 -e 'outline-none|outline:\s*(none|0)\b'
emit A1 "Focus outline removed" "$(printf '%s' "$OUT" | rg -v 'focus-visible|focus:|focus-within|aria-selected:|data-\[highlighted')"
scan A2 -e '<button[^>]*>\s*<(svg|[A-Z]\w*Icon|Icon)\b'
emit A2 "Icon-only control with no name" "$(printf '%s' "$OUT" | rg -v 'aria-label|aria-labelledby|sr-only|visually-hidden')"

# ---- DESIGN.md drift ----
check D1 "Raw value outside the tokens" \
  '(bg|text|border|fill|stroke|from|to|via|shadow|ring)-\[#[0-9a-fA-F]{3,8}\]|(^|[\s"\x27\x60:])(p|m|px|py|pt|pb|pl|pr|mx|my|mt|mb|ml|mr|gap|gap-x|gap-y|space-x|space-y|text|rounded)-\[\d+(\.\d+)?(px|rem)\]'

echo
if [ "${#ERRS[@]}" -gt 0 ]; then
  echo "slop-scan: ripgrep failed on these checks, so they were NOT run; check them by hand:"
  printf '  %s\n' "${ERRS[@]}"
fi
if [ "${#FILES[@]}" -gt 0 ] && [ "${#FOUND[@]}" -eq 0 ]; then
  echo "slop-scan: no candidates. Run the manual checks in references/slop.md."
else
  echo "slop-scan: candidates for ${FOUND[*]}. Judge each against references/slop.md."
fi
exit 0
