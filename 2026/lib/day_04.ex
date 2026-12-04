defmodule Day04 do
  def part1(input) do
    input
    |> Utils.lines()
    |> Enum.map(&min_instructions/1)
    |> Enum.sum()
  end

  def part2(input) do
    input
    |> Utils.lines()
    |> Enum.join()
    |> min_instructions()
  end

  defp min_instructions(barcode) do
    colors = String.graphemes(barcode)
    Enum.find(1..length(colors), fn l -> prints?(colors, l) end)
  end

  defp prints?(colors, l) do
    colors
    |> Enum.with_index()
    |> Enum.group_by(fn {_c, i} -> rem(i, l) end, fn {c, _i} -> c end)
    |> Map.values()
    |> Enum.all?(fn group ->
      group
      |> Enum.reject(&(&1 == "?"))
      |> Enum.uniq()
      |> length() <= 1
    end)
  end
end
