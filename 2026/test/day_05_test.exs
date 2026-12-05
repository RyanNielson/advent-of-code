defmodule Day05Test do
  use ExUnit.Case

  import TestHelper
  import Day05

  test "part1" do
    assert part1(input("day_05_example_1")) == 4268
    assert part1(input("day_05")) == 24972
  end

  test "part2" do
    assert part2(input("day_05_example_1")) == 35_332_647
    assert part2(input("day_05")) == 38_828_852
  end
end
