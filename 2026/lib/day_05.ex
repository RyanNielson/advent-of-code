defmodule Day05 do
  def part1(input) do
    input
    |> String.replace(["[", "]"], "")
    |> sequences()
    |> Enum.map(fn sequence ->
      sequence |> Enum.reduce(0, &operation/2)
    end)
    |> Enum.uniq()
    |> Enum.sum()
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

  def part2(input) do
    input
  end

  defp sequences(input) do
    list = input |> String.trim() |> String.split(" ")
    ones = for x <- list, do: [x]
    twos = for x <- list, y <- list, do: [x, y]
    threes = for x <- list, y <- list, z <- list, do: [x, y, z]

    ones ++ twos ++ threes
  end
end
