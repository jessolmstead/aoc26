#!/usr/bin/env bash
# Usage: ./new-day.sh <day>   e.g. ./new-day.sh 2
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
anyhow.workspace = true
TOML
    cat > "$CRATE/src/main.rs" <<'RS'
use std::fs::File;
use std::io::{BufRead, BufReader};
use std::path::Path;

use anyhow::Context;

fn main() -> anyhow::Result<()> {
    // `cargo run -p dayNN` reads input/; `cargo run -p dayNN -- --test` reads test_input/.
    let dir = if std::env::args().any(|a| a == "--test") {
        "test_input"
    } else {
        "input"
    };
    let path = Path::new(env!("CARGO_MANIFEST_DIR"))
        .join("..")
        .join(dir)
        .join(concat!(env!("CARGO_PKG_NAME"), ".txt"));
    let f = File::open(&path).with_context(|| format!("opening {}", path.display()))?;
    let reader = BufReader::new(f);

    let data = parse(reader)?;
    println!("Part 1: {}", part1(&data)?);
    println!("Part 2: {}", part2(&data)?);

    Ok(())
}

fn parse(reader: impl BufRead) -> anyhow::Result<Vec<String>> {
    let mut data = Vec::new();
    for line in reader.lines() {
        let line = line?;
        data.push(line);
    }
    Ok(data)
}

fn part1(data: &[String]) -> anyhow::Result<usize> {
    let _ = data;
    Ok(0)
}

fn part2(data: &[String]) -> anyhow::Result<usize> {
    let _ = data;
    Ok(0)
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
