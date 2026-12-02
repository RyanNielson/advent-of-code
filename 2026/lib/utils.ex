defmodule Utils do
  @doc ~S"""
  Splits input into lines, dropping blank ones.

      iex> Utils.lines("a\nb\n\nc\n")
      ["a", "b", "c"]
  """
  def lines(input), do: String.split(input, "\n", trim: true)

  @spec ints(binary()) :: list()
  @doc ~S"""
  Extracts every integer (including negatives) from a string.

      iex> Utils.ints("x=12, y=-3 -> 7")
      [12, -3, 7]
  """
  def ints(input) do
    Regex.scan(~r/-?\d+/, input) |> Enum.map(fn [n] -> String.to_integer(n) end)
  end

  @doc ~S"""
  Parses a character grid into a map of `{row, col} => char`.

      iex> Utils.grid("ab\ncd")
      %{{0, 0} => "a", {0, 1} => "b", {1, 0} => "c", {1, 1} => "d"}
  """
  def grid(input) do
    for {line, row} <- Enum.with_index(lines(input)),
        {char, col} <- Enum.with_index(String.graphemes(line)),
        into: %{},
        do: {{row, col}, char}
  end

  @doc ~S"""
  The 4 orthogonal neighbours of a `{row, col}` position.

      iex> Utils.neighbours({1, 1})
      [{0, 1}, {2, 1}, {1, 0}, {1, 2}]
  """
  def neighbours({r, c}), do: [{r - 1, c}, {r + 1, c}, {r, c - 1}, {r, c + 1}]
end
