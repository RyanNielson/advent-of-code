defmodule Day06Test do
  use ExUnit.Case

  import TestHelper
  import Day06

  test "part1" do
    assert part1(input("day_06_example_1")) == "6"
    assert part1(input("day_06")) == "1676"
  end

  test "part2" do
    # assert part2(input("day_06_example_1")) == 123
    # assert part2(input("day_06")) == 456
  end
end
