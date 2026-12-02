# Advent of Code 2026 (Gleam)

## Commands

```bash
gleam run -- 1 example   # run day 1 with input/day01_example.txt
gleam run -- 1           # run day 1 with input/day01.txt
gleam test               # run all tests
```

## Layout

- `src/aoc_2026.gleam` — entry point; reads CLI args and runs a day
- `src/days/day_01.gleam` — day 1 solution (`parse`, `part_1`, `part_2`)
- `test/days/day_01_test.gleam` — day 1 tests
- `input/day01_example.txt` — example input (tracked in git)
- `input/day01.txt` — your puzzle input (gitignored)

## Adding a new day

1. Copy `src/days/day_01.gleam` to `src/days/day_02.gleam`
2. Copy `test/days/day_01_test.gleam` to `test/days/day_02_test.gleam`
3. Add `import days/day_02` and two match lines in `src/aoc_2026.gleam`
4. Put your inputs in `input/day02_example.txt` and `input/day02.txt`
