defmodule Day03 do
  def part1(input) do
    grid = input |> Utils.grid()
    {{{min_x, _}, _}, {{max_x, _}, _}} = grid |> Enum.min_max_by(fn {{x, _}, _} -> x end)
    {{{_, min_y}, _}, {{_, max_y}, _}} = grid |> Enum.min_max_by(fn {{_, y}, _} -> y end)
    {min_x, max_x, min_y, max_y}

    tree_positions = grid |> Enum.filter(fn {_, c} -> c == "#" end) |> Enum.map(&elem(&1, 0))

    tree_positions
    |> Enum.map(fn {tree_x, tree_y} ->
      {dx, dy} = {max_x - tree_x, max_y - tree_y}
      min_d = min(dx, dy)

      Enum.count(1..min_d//1, fn offset ->
        Enum.member?(tree_positions, {tree_x + offset, tree_y}) and
          Enum.member?(tree_positions, {tree_x, tree_y + offset}) and
          Enum.member?(tree_positions, {tree_x + offset, tree_y + offset})
      end)
    end)
    |> Enum.sum()
  end

  def part2(input) do
    input
  end
end
