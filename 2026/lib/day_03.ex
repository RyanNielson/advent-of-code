defmodule Day03 do
  def part1(input) do
    grid = Utils.grid(input)
    {x_positions, y_positions} = grid |> Map.keys() |> Enum.unzip()
    {max_x, max_y} = {Enum.max(x_positions), Enum.max(y_positions)}
    trees = for {position, "#"} <- grid, into: MapSet.new(), do: position

    for {x, y} <- trees,
        offset <- 1..min(max_x - x, max_y - y)//1,
        {x + offset, y} in trees and {x, y + offset} in trees and
          {x + offset, y + offset} in trees,
        reduce: 0 do
      count -> count + 1
    end
  end

  def part2(input) do
    input
  end
end
