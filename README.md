# Advent of Code

## Setup

Save your `adventofcode.com` `session` cookie in `.aoc_session` (or set `AOC_SESSION`).

## Fetch a day

Run from the project root:

```bash
./helpers/fetch_aoc.sh <day> [year] [--force]
```

Saves `input.txt` to `<year>/<day>/`.

## Build and run

Copy the Makefile into the day folder and run from there:

```bash
cp helpers/Makefile <year>/<day>/
make build
make run
```
