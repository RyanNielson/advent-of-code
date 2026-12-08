defmodule Day08Test do
  use ExUnit.Case

  import TestHelper
  import Day08

  test "part1" do
    assert part1(input("day_08_example_1")) == "dceacbed"
    assert part1(input("day_08")) == "gfdnbpnvpfdnvrgf"
  end

  test "part2" do
    # assert part2(input("day_08_example_1")) == 123
    # assert part2(input("day_08")) == 456
  end
end
