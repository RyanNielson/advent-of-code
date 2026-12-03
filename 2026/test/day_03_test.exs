defmodule Day03Test do
  use ExUnit.Case

  import TestHelper
  import Day03

  test "part1" do
    assert part1(input("day_03_example_1")) == 1
    assert part1(input("day_03_example_2")) == 1
    assert part1(input("day_03_example_3")) == 1
    assert part1(input("day_03_example_4")) == 1
    assert part1(input("day_03_example_5")) == 2
    assert part1(input("day_03_example_6")) == 2
    assert part1(input("day_03_example_7")) == 2
    assert part1(input("day_03_example_8")) == 2
    assert part1(input("day_03_example_9")) == 5
    assert part1(input("day_03_example_10")) == 30
    assert part1(input("day_03")) == 347
  end

  test "part2" do
    assert part2(input("day_03_example_11")) == 1
    assert part2(input("day_03_example_12")) == 1
    assert part2(input("day_03_example_13")) == 1
    assert part2(input("day_03_example_14")) == 1
    assert part2(input("day_03_example_15")) == 6
    assert part2(input("day_03_example_16")) == 6
    assert part2(input("day_03_example_17")) == 5
    assert part2(input("day_03_example_18")) == 196
    assert part2(input("day_03")) == 1579
  end
end
