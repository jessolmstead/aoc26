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
