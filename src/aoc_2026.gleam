import argv
import days/day_01
import gleam/io
import simplifile

pub fn main() -> Nil {
  case argv.load().arguments {
    ["1"] -> run("input/day01.txt", day_01.part_1, day_01.part_2)
    ["1", "example"] ->
      run("input/day01_example.txt", day_01.part_1, day_01.part_2)
    _ -> io.println("Usage: gleam run -- <day> [example]")
  }
}

fn run(
  path: String,
  part_1: fn(String) -> String,
  part_2: fn(String) -> String,
) -> Nil {
  case simplifile.read(path) {
    Ok(input) -> {
      io.println("Part 1: " <> part_1(input))
      io.println("Part 2: " <> part_2(input))
    }
    Error(_) -> io.println("Could not read file: " <> path)
  }
}
