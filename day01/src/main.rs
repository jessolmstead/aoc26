use std::collections::HashMap;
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
    let data = load(dir)?;
    println!("Part 1: {}", part1(&data)?);
    println!("Part 2: {}", part2(&data)?);

    Ok(())
}

fn load(dir: &str) -> anyhow::Result<Vec<String>> {
    let path = Path::new(env!("CARGO_MANIFEST_DIR"))
        .join("..")
        .join(dir)
        .join(concat!(env!("CARGO_PKG_NAME"), ".txt"));
    let f = File::open(&path).with_context(|| format!("opening {}", path.display()))?;
    parse(BufReader::new(f))
}

fn parse(reader: impl BufRead) -> anyhow::Result<Vec<String>> {
    let mut data = Vec::new();
    for line in reader.lines() {
        let line = line?;
        data.push(line);
    }
    Ok(data)
}

fn ids(data: &[String]) -> Vec<usize> {
    data.iter()
        .map(|s| s.parse::<usize>())
        .flatten()
        .collect()
}

fn counts(ids: &[usize]) -> HashMap<usize, usize> {
    let mut counts = HashMap::new();
    for &id in ids {
        *counts.entry(id).or_insert(0) += 1;
    }

    counts
}

fn part1(data: &[String]) -> anyhow::Result<usize> {
    let ids = ids(data);
    let counts = counts(&ids);
    let mut counts_vec = counts.iter().collect::<Vec<_>>();
    counts_vec.sort_by(|a, b| b.1.cmp(a.1));

    let result = counts_vec.iter()
        .take(3)
        .map(|(k, _v)| *k)
        .product();

    Ok(result)
}

fn part2(data: &[String]) -> anyhow::Result<usize> {
    let counts = counts(&ids(data));
    let mut counts_vec = counts.iter().collect::<Vec<_>>();
    counts_vec.sort_by(|a, b| a.1.cmp(b.1));

    let result = counts_vec.iter()
        .take(3)
        .map(|(k, _v)| *k)
        .product();
    
    Ok(result)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn part1_sample() -> anyhow::Result<()> {
        let data = load("test_input")?;
        assert_eq!(part1(&data)?, 186276);
        Ok(())
    }
}
