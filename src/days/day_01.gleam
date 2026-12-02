import gleam/int
import gleam/list
import gleam/string

pub fn parse(input: String) -> List(Int) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.filter_map(int.parse)
}

pub fn part_1(input: String) -> String {
  input
  |> parse
  |> int.sum
  |> int.to_string
}

pub fn part_2(input: String) -> String {
  input
  |> parse
  |> list.length
  |> int.to_string
}
