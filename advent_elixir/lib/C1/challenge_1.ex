defmodule Advent.C1.Common do
  def str_to_int(value) do
    case value do
      "L" <> str -> {"L", Integer.parse(str) |> elem(0)}
      "R" <> str -> {"R", Integer.parse(str) |> elem(0)}
    end
  end
end

defmodule Advent.C1.P1 do
  @moduledoc false

  require Logger

  import Advent.C1.Common

  def run(input, start \\ 50) do
    Enum.reduce(input, {start, 0}, fn move, {acc, count} ->
      {move, move_int} = str_to_int(move)

      case move_dial(move, move_int, acc) do
        0 -> {0, count + 1}
        value -> {value, count}
      end
    end)
    |> elem(1)
  end

  def move_dial("L", value, start) do
    case rem(start - value, 100) do
      result when result < 0 -> 100 + result
      result -> result
    end
  end

  def move_dial("R", value, start) do
    rem(start + value, 100)
  end
end

defmodule Advent.C1.P2 do
  @moduledoc false

  import Advent.C1.Common

  require Logger

  def run(input, start \\ 50) do
    Enum.reduce(input, {start, 0}, fn move, {orig_start, count} ->
      {move, move_int} = str_to_int(move)

      {
        Advent.C1.P1.move_dial(move, move_int, orig_start),
        count + rotation_count(orig_start, move, move_int)
      }
    end)
    |> elem(1)
  end

  def rotation_count(_orig, _move, 0), do: 0

  def rotation_count(orig, "L", move_int) do
    case {orig, move_int >= orig} do
      {0, true} -> div(move_int - orig, 100)
      {_, true} -> 1 + div(move_int - orig, 100)
      _ -> 0
    end
  end

  def rotation_count(orig, "R", move_int) do
    delta = (100 - orig)
    if move_int >= delta do
      1 + div(move_int - delta, 100)
    else
      0
    end
  end
end
