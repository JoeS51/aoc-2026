fn main() {
    let instructions = "vbgyor";
    let pattern = "";
    // let mut total = 0;
    let mut curr_idx = 1;
    for b in instructions.bytes() {
        println!("{}", b as char);
        while pattern.as_bytes()[curr_idx] != b {
            curr_idx += 1;
        }
        curr_idx += 1;
    }
    println!("{}", curr_idx - 1);
}
