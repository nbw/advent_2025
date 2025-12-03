defmodule Advent.C3.Common do
  def calc_index(input) do
    lookup =
      input
      |> Enum.with_index()
      |> Enum.reduce(%{}, fn {num_str, index}, acc ->
        Map.put_new(acc, num_str, index)
      end)

    index =
      ["9", "8", "7", "6", "5", "4", "3", "2", "1", "0"]
      |> Enum.reduce_while("0", fn num, acc ->
        cond do
          Map.has_key?(lookup, num) -> {:halt, Map.get(lookup, num)}
          num == "0" -> {:halt, Map.get(lookup, num)}
          true -> {:cont, acc}
        end
      end)

    index
  end

  def process_battery(input, start) do
    Enum.reduce(start..0, {"", 0}, fn end_drop, {num, front_drop} ->
      input_sliced =
        input
        |> Enum.drop(front_drop)
        |> Enum.drop(end_drop)

      index = calc_index(input_sliced)

      {num <> Enum.at(input_sliced, index), index + front_drop + 1}
    end)
    |> elem(0)
    |> Integer.parse()
    |> elem(0)
  end
end

defmodule Advent.C3.P1 do
  @moduledoc false

  import Advent.C3.Common

  def run(input) do
    Enum.map(input, &process_battery(&1, -1))
    |> Enum.sum()
  end
end

defmodule Advent.C3.P2 do
  @moduledoc false

  import Advent.C3.Common

  def run(input) do
    Enum.map(input, &process_battery(&1, -11))
    |> Enum.sum()
  end
end
