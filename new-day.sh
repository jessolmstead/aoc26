#!/usr/bin/env bash
# Usage: ./new-day <day>   e.g. ./new-day 2
# Creates dayNN/ from a template and downloads input/dayNN.txt.
set -euo pipefail
cd "$(dirname "$0")"

YEAR=2026
[[ $# -eq 1 && $1 =~ ^[0-9]+$ ]] || { echo "usage: $0 <day>" >&2; exit 1; }
DAY=$((10#$1))
NN=$(printf '%02d' "$DAY")
CRATE="day$NN"

if [[ -e $CRATE ]]; then
    echo "$CRATE already exists, skipping crate creation"
else
    mkdir -p "$CRATE/src"
    cat > "$CRATE/Cargo.toml" <<TOML
[package]
name = "$CRATE"
version = "0.1.0"
edition.workspace = true

[dependencies]
TOML
    cat > "$CRATE/src/main.rs" <<'RS'
use std::{env, fs, path::Path};

fn part1(input: &str) -> impl std::fmt::Display {
    let _ = input;
    0
}

fn part2(input: &str) -> impl std::fmt::Display {
    let _ = input;
    0
}

fn main() {
    // `cargo run -p dayNN` uses input/; `cargo run -p dayNN -- test` uses test_input/.
    let dir = match env::args().nth(1).as_deref() {
        Some("test") => "test_input",
        _ => "input",
    };
    let name = env!("CARGO_PKG_NAME");
    let path = Path::new(env!("CARGO_MANIFEST_DIR")).join(format!("../{dir}/{name}.txt"));
    let input = fs::read_to_string(&path)
        .unwrap_or_else(|e| panic!("couldn't read {}: {e}", path.display()));

    println!("Part 1: {}", part1(&input));
    println!("Part 2: {}", part2(&input));
}
RS
    echo "created $CRATE"
fi

touch "test_input/$CRATE.txt"

mkdir -p input
INPUT="input/$CRATE.txt"
if [[ -s $INPUT ]]; then
    echo "$INPUT already present"
elif [[ ! -f .aoc_session ]]; then
    echo "no .aoc_session file; skipping input download (paste your session cookie value into .aoc_session)"
else
    if curl -sS --fail \
        -A "aoc26 personal input fetcher (curl)" \
        -b "session=$(tr -d '[:space:]' < .aoc_session)" \
        "https://adventofcode.com/$YEAR/day/$DAY/input" -o "$INPUT"; then
        echo "downloaded $INPUT"
    else
        rm -f "$INPUT"
        echo "input download failed (puzzle not unlocked yet, or session expired?)" >&2
    fi
fi
