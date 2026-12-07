defmodule Day06 do
  def part1(input) do
    graph =
      input
      |> Utils.lines()
      |> Enum.reduce(%{}, fn line, acc ->
        [left | right] = String.split(line, ["-", ","])

        acc =
          Map.update(acc, left, MapSet.new(right), fn existing ->
            MapSet.union(existing, MapSet.new(right))
          end)

        right
        |> Enum.reduce(acc, fn value, acc2 ->
          Map.update(acc2, value, MapSet.new([left]), fn existing ->
            MapSet.put(existing, left)
          end)
        end)
      end)

    Stream.iterate(1, &(&1 + 1))
    |> Enum.reduce_while(graph, fn _n, acc ->
      to_remove =
        Enum.filter(acc, fn {_k, v} ->
          MapSet.size(v) <= 2
        end)
        |> Enum.map(&elem(&1, 0))

      acc = Map.drop(acc, to_remove)
      to_remove = MapSet.new(to_remove)

      acc =
        Map.new(acc, fn {key, set} ->
          {key, MapSet.difference(set, to_remove)}
        end)

      if map_size(acc) == 1 do
        [key] = Map.keys(acc)
        {:halt, key}
      else
        {:cont, acc}
      end
    end)
  end

  def part2(input) do
    input
  end
end
