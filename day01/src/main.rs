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
