defmodule Advent.C2.Common do
  def into_ranges([a, b]) do
    a..b
  end
end

defmodule Advent.C2.P1 do
  @moduledoc false

  require Logger

  import Advent.C2.Common

  def run(input) do
    input
    |> Enum.map(&into_ranges/1)
    |> Enum.flat_map(&count_invalids/1)
    |> Enum.sum()
  end

  def count_invalids(range) do
    Enum.reduce(range, [], fn i, acc ->
      i_str = to_string(i)
      midpoint = div(String.length(i_str), 2)
      {first_half, second_half} = String.split_at(i_str, midpoint)

      if first_half == second_half do
        [i | acc]
      else
        acc
      end
    end)
  end
end

defmodule Advent.C2.P2 do
  @moduledoc false

  import Advent.C2.Common

  require Logger

  def run(input) do
    input
    |> Enum.map(&into_ranges/1)
    |> Enum.flat_map(&count_invalids/1)
    |> Enum.sum()
  end

  def count_invalids(range) do
    Enum.reduce(range, [], fn i, acc ->
      i_str = to_string(i)

      range =
        cond do
          i < 10 ->
            # basically skip these
            0..0

          i < 100 ->
            1..1

          true ->
            1..(String.length(i_str) - 1)
        end

      Enum.reduce_while(range, nil, fn index, _acc ->
        {pattern, _second_half} = String.split_at(i_str, index)

        String.split(i_str, pattern)
        |> Enum.all?(fn r -> r == "" end)
        |> case do
          true -> {:halt, [i | acc]}
          false -> {:cont, acc}
        end
      end)
    end)
  end
end
