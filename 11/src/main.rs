use std::env;
use std::fs;

fn main() {
    let filename = env::args().nth(1).expect("Give an input file");
    let contents = fs::read_to_string(filename).expect("could not read file");
    let count = contents.lines().count();
    println!("{count} lines");
}
