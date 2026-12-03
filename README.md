# Advent of Code 2026

Solutions in C and Rust.

```
c/dayNN/main.c        C solutions (shared helpers go in c/common/)
rust/dayNN/           Rust crates in one Cargo workspace (src/bin/part1.rs, part2.rs)
inputs/dayNN.txt      puzzle inputs
```

## Running

```sh
make DAY=01 run              # C: build/day01 inputs/day01.txt
make rust DAY=02 BIN=part2   # Rust: cargo run -p day02 --bin part2
```

## New Rust day

```sh
cd rust && cargo new day03 && mkdir day03/src/bin && mv day03/src/main.rs day03/src/bin/part1.rs
```
