defmodule Day01 do
  def part_1(input), do: solve(input, :desc)

  def part_2(input), do: solve(input, :asc)

  defp solve(input, order) do
    input
    |> Utils.ints()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_number, count} -> count end, order)
    |> Enum.take(3)
    |> Enum.map(fn {number, _count} -> number end)
    |> Enum.product()
  end
end
