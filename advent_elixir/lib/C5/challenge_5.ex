defmodule Advent.C5.Common do
end

defmodule Advent.C5.P1 do
  @moduledoc false

  import Advent.C5.Common

  def run([ranges, avail]) do
    Enum.reduce(avail, 0, fn id, acc ->
      Enum.any?(ranges, fn [min, max] -> fresh?(min, max, id) end)
      |> case do
        true -> acc + 1
        false -> acc
      end
    end)
  end

  def fresh?(min, max, value) do
    value >= min && value <= max
  end
end

defmodule Advent.C5.P2 do
  @moduledoc false

  import Advent.C5.Common

  def run([ranges, _avail]) do
    process(ranges)
    |> Enum.map(fn [x, y] -> y - x + 1 end)
    |> Enum.sum
  end

  def process(ranges, acc \\ [])

  def process([head | ranges] = full_range, acc) do
    [a, b] = head

    overlaps = Enum.reject(ranges, fn [x, y] -> Range.disjoint?(a..b, x..y) end)

    {r, a} =
      if Enum.empty?(overlaps) do
        {ranges, [head | acc]}
      else
        to_merge_ranges = [head] ++ overlaps

        [min, _] = Enum.min_by(to_merge_ranges, fn [x, _y] -> x end)
        [_, max] = Enum.max_by(to_merge_ranges, fn [_x, y] -> y end)

        merged_range = [min, max]

        new_range = full_range -- (to_merge_ranges)

        {([merged_range] ++ new_range), acc}
      end

    process(r, a)
  end

  def process([], acc) do
    acc
  end
end
