defmodule Day07 do
  def part1(input) do
    input
    |> parse()
    |> handle_instructions(%{})
    |> then(fn {x, y} -> "#{x},#{y}" end)
  end

  defp handle_instructions(_, %{"SHOVEL" => coord}), do: coord

  defp handle_instructions(instructions, locations) do
    {remaining, locations} =
      Enum.flat_map_reduce(instructions, locations, &instruction/2)

    handle_instructions(remaining, locations)
  end

  defp instruction({:at, name, coord}, locations) do
    {[], Map.put(locations, name, coord)}
  end

  defp instruction({:offset, name, from, {dx, dy}} = instruction, locations) do
    case locations do
      %{^from => {x, y}} -> {[], Map.put(locations, name, {x + dx, y + dy})}
      _ -> {[instruction], locations}
    end
  end

  defp instruction({:between, name, a, b} = instruction, locations) do
    case locations do
      %{^a => {ax, ay}, ^b => {bx, by}} ->
        {[], Map.put(locations, name, {div(ax + bx, 2), div(ay + by, 2)})}

      _ ->
        {[instruction], locations}
    end
  end

  defp parse(input) do
    input
    |> Utils.lines()
    |> Enum.map(fn line ->
      case String.split(line, " ") do
        [name, "is", "at", coord] -> {:at, name, parse_coord(coord)}
        [name, "is", offset, "from", other] -> {:offset, name, other, parse_coord(offset)}
        [name, "is", "between", a, "and", b] -> {:between, name, a, b}
      end
    end)
  end

  defp parse_coord(s) do
    s |> String.split(",") |> Enum.map(&String.to_integer/1) |> List.to_tuple()
  end

  def part2(input) do
    input
  end
end
