defmodule Day01Test do
  use ExUnit.Case, async: true

  import TestHelper

  test "part 1" do
    assert Day01.part_1(input("day_01_example_1")) == 186_276
    assert Day01.part_1(input("day_01")) == 64_195_560
  end

  test "part 2" do
    assert Day01.part_2(input("day_01_example_1")) == 193_050
    assert Day01.part_2(input("day_01")) == 294_123_312
  end
end
