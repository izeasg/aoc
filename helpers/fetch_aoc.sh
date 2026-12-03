#!/usr/bin/env bash
set -euo pipefail

# Download Advent of Code puzzle input for a specific day.
# Usage: ./fetch_aoc.sh <day> [year] [--force]
# Session cookie: set AOC_SESSION env var or store it in a .aoc_session file.

usage() {
  echo "Usage: $0 <day (1-25)> [year] [--force]"
  exit 1
}

DAY=""
YEAR="$(date +%Y)"
FORCE=0

for arg in "$@"; do
  case "$arg" in
    --force|-f)
      FORCE=1
      ;;
    -h|--help)
      usage
      ;;
    *)
      if [[ -z "$DAY" ]]; then
        DAY="$arg"
      else
        YEAR="$arg"
      fi
      ;;
  esac
done

if [[ -z "$DAY" ]] || ! [[ "$DAY" =~ ^[0-9]+$ ]] || (( DAY < 1 || DAY > 25 )); then
  usage
fi

if ! [[ "$YEAR" =~ ^[0-9]{4}$ ]]; then
  echo "Error: year must be a 4-digit number." >&2
  exit 1
fi

# Strip leading zeros for URL (e.g. 03 -> 3) and pad for folder name (e.g. 3 -> 03)
DAY_NUM=$((10#$DAY))
DAY_PAD=$(printf "%02d" "$DAY_NUM")

# Load session cookie from environment or .aoc_session file
SESSION="${AOC_SESSION:-}"
if [[ -z "$SESSION" && -f ".aoc_session" ]]; then
  SESSION="$(tr -d '[:space:]' < .aoc_session)"
fi

if [[ -z "$SESSION" ]]; then
  echo "Error: AOC_SESSION is not set and .aoc_session file was not found." >&2
  echo "Export AOC_SESSION or save your session cookie in .aoc_session." >&2
  exit 1
fi

USER_AGENT="${AOC_USER_AGENT:-aoc-bash-fetcher (personal local script)}"
BASE_URL="https://adventofcode.com/${YEAR}/day/${DAY_NUM}"
OUT_DIR="${YEAR}/${DAY_PAD}"
INPUT_FILE="${OUT_DIR}/input.txt"

mkdir -p "$OUT_DIR"

# Download input (cached unless --force is used)
if [[ -s "$INPUT_FILE" && "$FORCE" -eq 0 ]]; then
  echo "Input already exists: ${INPUT_FILE} (use --force to re-download)"
else
  TMP_INPUT="$(mktemp)"
  if curl -fsSL \
    -H "Cookie: session=${SESSION}" \
    -H "User-Agent: ${USER_AGENT}" \
    "${BASE_URL}/input" -o "$TMP_INPUT"; then
    mv "$TMP_INPUT" "$INPUT_FILE"
    echo "Saved input to ${INPUT_FILE}"
  else
    rm -f "$TMP_INPUT"
    echo "Error: failed to download input from ${BASE_URL}/input" >&2
    exit 1
  fi
fi
