defmodule Day02Test do
  use ExUnit.Case

  import TestHelper
  import Day02

  test "part1" do
    assert part1(input("day_02_example_1")) == 16
    assert part1(input("day_02_example_2")) == 11
    assert part1(input("day_02_example_3")) == 30
    assert part1(input("day_02_example_4")) == 35
    assert part1(input("day_02")) == 3397
  end

  test "part2" do
    assert part2(input("day_02_example_5")) == 32
    assert part2(input("day_02")) == 5515
  end
end
