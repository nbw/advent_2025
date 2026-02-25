defmodule Advent.C1.Common do
  def parse_move("L" <> str), do: {:left, String.to_integer(str)}
  def parse_move("R" <> str), do: {:right, String.to_integer(str)}
end

defmodule Advent.C1.P1 do
  @moduledoc false

  import Advent.C1.Common

  def run(input, start \\ 50) do
    input
    |> Enum.scan(start, &next_position/2)
    |> Enum.count(&(&1 == 0))
  end

  def next_position(move, pos) do
    case parse_move(move) do
      {:left, n} -> Integer.mod(pos - n, 100)
      {:right, n} -> Integer.mod(pos + n, 100)
    end
  end
end

defmodule Advent.C1.P2 do
  @moduledoc false

  import Advent.C1.Common

  alias Advent.C1.P1

  def run(input, start \\ 50) do
    {_pos, rotations} =
      Enum.reduce(input, {start, 0}, fn move, {pos, count} ->
        {P1.next_position(move, pos), count + zero_crossings(move, pos)}
      end)

    rotations
  end

  defp zero_crossings(move, pos) do
    case parse_move(move) do
      {:left, n} ->
        Integer.floor_div(pos - 1, 100) - Integer.floor_div(pos - n - 1, 100)

      {:right, n} ->
        Integer.floor_div(pos + n, 100) - Integer.floor_div(pos, 100)
    end
  end
end
