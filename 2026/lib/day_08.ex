defmodule Day08 do
  def part1(input) do
    {seed, start, length} =
      input
      |> Utils.lines()
      |> Enum.map(fn line ->
        line |> String.split(": ") |> Enum.at(1)
      end)
      |> then(fn [seed, start, length] ->
        {seed, String.to_integer(start), String.to_integer(length)}
      end)

    0..(start + length)
    |> Enum.reduce_while(seed, fn n, acc ->
      slice = String.slice(acc, n, n + 1)

      if String.length(acc) >= start + length - 1 do
        {:halt, String.slice(acc, start - 1, length)}
      else
        {:cont, acc <> String.reverse(slice)}
      end
    end)
  end

  def part2(input) do
    input
  end
end
