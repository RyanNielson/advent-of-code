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
    trees = for {position, "#"} <- Utils.grid(input), into: MapSet.new(), do: position

    count =
      for a <- trees,
          b <- trees,
          a != b,
          {c, d} = corners(a, b),
          c in trees and d in trees,
          reduce: 0 do
        count -> count + 1
      end

    div(count, 4)
  end

  defp corners({x1, y1}, {x2, y2}) do
    {dx, dy} = {x2 - x1, y2 - y1}
    # Rotating/getting other side is swapping difference and negating one.
    {{x2 - dy, y2 + dx}, {x1 - dy, y1 + dx}}
  end
end
