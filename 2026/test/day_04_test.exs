defmodule Day04Test do
  use ExUnit.Case

  import TestHelper
  import Day04

  test "part1" do
    assert part1(input("day_04_example_1")) == 16
    assert part1(input("day_04")) == 8019
  end

  test "part2" do
    assert part2(input("day_04_example_2")) == 16
    assert part2(input("day_04")) == 1561
  end
end
