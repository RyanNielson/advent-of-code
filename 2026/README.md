# Advent of Code 2026 — Elixir

Solutions to [Advent of Code 2026](https://adventofcode.com/2026) in Elixir.

## Layout

```
lib/
  day_NN.ex              # DayNN.part1/1, DayNN.part2/1
  utils.ex               # shared parsing helpers (lines, ints, grid, neighbours)
  mix/tasks/day.ex       # `mix day N` generator
test/
  day_NN_test.exs        # example + real-input assertions
  utils_test.exs         # doctests for Utils
  test_helper.exs        # TestHelper.input/1, excludes :slow tests
  input/
    day_NN               # puzzle input
    day_NN_example_1     # examples from the puzzle text
```

## Starting a day

1. Generate the files (run from this folder):

   ```sh
   mix day 3
   ```

   This creates `lib/day_03.ex`, `test/day_03_test.exs`, `test/input/day_03` and
   `test/input/day_03_example_1`. It asks before overwriting anything.

2. Paste the puzzle's example into `test/input/day_03_example_1`. If there are
   more examples, add `day_03_example_2`, `day_03_example_3`, ...
3. Paste your puzzle input into `test/input/day_03`.
4. In `test/day_03_test.exs`, set the expected answer for the example.
5. Solve `part1` until the example test passes:

   ```sh
   mix test test/day_03_test.exs
   ```

6. Uncomment the real-input assertion, submit the answer it prints in the failure,
   then fill in the correct value so later refactors can't break it.
7. Repeat for `part2`.

Tips:

- `TestHelper.input/1` trims whitespace, so there's no trailing newline to deal with. Use `input("day_03", false)` if leading or trailing whitespace matters.
- Check `Utils` before writing parsing code: `Utils.ints/1` pulls every number out of a string, and `Utils.grid/1` turns a character grid into a `{row, col}` map.
- For a single line of characters, use `String.graphemes/1`, not `String.split(s, "")`. The latter adds an empty string at each end.

## Running tests

| Command                            | Runs                                     |
| ---------------------------------- | ---------------------------------------- |
| `mix test test/day_03_test.exs`    | One day                                  |
| `mix test test/day_03_test.exs:10` | The single test on line 10               |
| `mix test`                         | Every day, skipping tests tagged `:slow` |
| `mix test --include slow`          | Everything, including slow tests         |
| `mix test --failed`                | Only the tests that failed last run      |
| `mix test test/utils_test.exs`     | The `Utils` doctests                     |

### Slow tests

If a part takes a while, tag it so plain `mix test` skips it:

```elixir
@tag :slow
test "part2" do
  ...
end
```

Running that day's file with `--include slow` still runs it.
