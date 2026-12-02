defmodule Day02 do
  def part1(input) do
    program = input |> String.graphemes()
    positions = "roygbv" |> String.graphemes() |> Enum.with_index() |> Map.new()

    program
    |> Enum.reduce({"r", 0}, fn next, {current, distance} ->
      {next, distance + distance(positions, current, next)}
    end)
    |> elem(1)

    # Create a map of distances from one color to another using pattern
    # roygbv
    # roygbvroygbvroy
  end

  def part2(input) do
    order = "rvbgyo" |> String.graphemes() |> Enum.with_index() |> Map.new()
    program = input |> String.graphemes() |> Enum.sort_by(&order[&1])
    positions = "roygbv" |> String.graphemes() |> Enum.with_index() |> Map.new()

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
