fn main() {
    // let input = include_str!("../../../../inputs/day03-sample.txt");
    let input = include_str!("../../../../inputs/day03.txt");
    let lines: Vec<&str> = input.lines().collect();
    let len_i = lines.len();
    let len_j = lines[0].len();
    let mut total = 0;
    for i in 0..len_i {
        for j in 0..len_j {
            for k in 1..len_i {
                if k + i >= len_i || k + j >= len_j {
                    continue;
                }
                let c = lines[i].as_bytes()[j] as char;
                if c != '#' {
                    continue;
                }
                if square_with_distance(&lines, i, j, k) {
                    total += 1;
                }
            }
        }
    }
    println!("{}", total);
}

fn square_with_distance(input: &[&str], i: usize, j: usize, dist: usize) -> bool {
    let top_row = input[i];
    let bottom_row = input[i + dist];
    let r = top_row.as_bytes()[j + dist] as char;
    let d = bottom_row.as_bytes()[j] as char;
    let diag = bottom_row.as_bytes()[j + dist] as char;
    if r != '#' || d != '#' || diag != '#' {
        return false;
    }
    true
}
