defmodule Day05 do
  def part1(input) do
    input
    |> buttons
    |> sequences()
    |> Enum.map(fn sequence ->
      sequence |> Enum.reduce(0, &operation/2)
    end)
    |> Enum.uniq()
    |> Enum.sum()
  end

  def part2(input) do
    start = MapSet.new([0])

    explore(start, start, buttons(input))
    |> Enum.sum()
  end

  defp buttons(input) do
    input |> String.trim() |> String.replace(["[", "]"], "") |> String.split(" ")
  end

  defp sequences(buttons) do
    ones = for x <- buttons, do: [x]
    twos = for x <- buttons, y <- buttons, do: [x, y]
    threes = for x <- buttons, y <- buttons, z <- buttons, do: [x, y, z]

    ones ++ twos ++ threes
  end

  defp explore(frontier, seen, buttons) do
    new =
      frontier
      |> Enum.flat_map(fn value ->
        buttons |> Enum.map(&operation(&1, value))
      end)
      |> Enum.filter(fn value -> value <= 9999 end)
      |> MapSet.new()
      |> MapSet.difference(seen)

    if Enum.empty?(new) do
      seen
    else
      explore(new, MapSet.union(seen, new), buttons)
    end
  end

  defp operation("oct", current) do
    current |> Integer.to_string(8) |> String.to_integer()
  end

  defp operation("bksp", current) do
    div(current, 10)
  end

  defp operation("*" <> n, current) do
    current * String.to_integer(n)
  end

  defp operation("/" <> n, current) do
    div(current, String.to_integer(n))
  end

  defp operation(<<from::binary-size(1), "->", to::binary-size(1)>>, current) do
    current |> Integer.to_string() |> String.replace(from, to) |> String.to_integer()
  end

  defp operation(<<d::binary-size(1)>>, current) do
    current * 10 + String.to_integer(d)
  end
end
