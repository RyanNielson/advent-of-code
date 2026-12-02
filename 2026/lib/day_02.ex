defmodule Day02 do
  @positions "roygbv" |> String.graphemes() |> Enum.with_index() |> Map.new()

  def part1(input) do
    program = input |> String.graphemes()
    total_distance(program, @positions)
  end

  def part2(input) do
    order = "rvbgyo" |> String.graphemes() |> Enum.with_index() |> Map.new()
    program = input |> String.graphemes() |> Enum.sort_by(&order[&1])
    total_distance(program, @positions)
  end

  defp total_distance(program, positions) do
    program
    |> Enum.reduce({"r", 0}, fn next, {current, distance} ->
      {next, distance + distance(positions, current, next)}
    end)
    |> elem(1)
  end

  defp distance(positions, same, same) do
    map_size(positions)
  end

  defp distance(positions, from, to) do
    Integer.mod(positions[to] - positions[from], map_size(positions))
  end
end
