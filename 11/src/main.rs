use regex::Regex;
use std::env;
use std::fs;

fn main() {
    let filename = env::args().nth(1).expect("Give an input file");
    let contents = fs::read_to_string(filename).expect("could not read file");
    let lines = contents.lines();

    let mut number: i64 = 2026;

    for line in lines {
        number = runline(number, line);
    }
    println!("{}", number)
}

fn runline(acc: i64, line: &str) -> i64 {
    let conditional = Regex::new(r"(<|>) (-?\d+)$").unwrap();
    let found = conditional.captures(line);
    if found.is_some() {
        let (_full, [sign, threshold_string]) = found.unwrap().extract();
        let threshold = threshold_string.parse::<i64>().unwrap();

        if sign == "<" {
            if acc >= threshold {
                return acc;
            }
        } else if sign == ">" {
            if acc <= threshold {
                return acc;
            }
        }
    }

    let equation = Regex::new(r"^acc = (acc|-?\d+) (\+|-) (acc|-?\d+)").unwrap();
    let found = equation.captures(line);
    let (_full, [first, sign, second]) = found.unwrap().extract();

    if sign == "+" {
        return getterm(acc, first) + getterm(acc, second)
    }
    return getterm(acc, first) - getterm(acc, second)


}

fn getterm(acc: i64, term: &str) -> i64 {
    if term == "acc" {
        return acc
    }
    let numerical_term = term.parse::<i64>().unwrap();
    return numerical_term;
}
