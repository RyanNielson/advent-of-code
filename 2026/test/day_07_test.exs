defmodule Day07Test do
  use ExUnit.Case

  import TestHelper
  import Day07

  test "part1" do
    assert part1(input("day_07_example_1")) == "10185,13797"
    assert part1(input("day_07")) == "19959,11185"
  end

  test "part2" do
    # assert part2(input("day_07_example_1")) == 123
    # assert part2(input("day_07")) == 456
  end
end
