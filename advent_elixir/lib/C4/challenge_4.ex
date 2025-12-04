defmodule Advent.C4.Common do
  def parse(input) do
    input
    |> Enum.map(fn row ->
      Enum.map(row, fn
        "." -> 0
        "@" -> 1
      end)
    end)
  end

  def get(matrix, x, y) do
    matrix
    |> Enum.at(y)
    |> Enum.at(x)
  end

  def width(matrix) do
    matrix
    |> List.first()
    |> length
  end

  def height(matrix) do
    matrix
    |> length()
  end

  def out_of_bounds?(matrix, x, y) do
    x < 0 || y < 0 || x > width(matrix) - 1 || y > height(matrix) - 1
  end

  def iter_matrix(matrix, func) do
    w = width(matrix)
    h = height(matrix)

    Enum.reduce(0..(h - 1), [], fn y, y_acc ->
      row =
        Enum.reduce(0..(w - 1), [], fn x, x_acc ->
          x_acc ++ [func.(matrix, x, y)]
        end)

      y_acc ++ [row]
    end)
  end

  def check_surrounding(matrix, x, y) do
    result =
      [
        {-1, -1},
        {0, -1},
        {1, -1},
        {-1, 0},
        {1, 0},
        {-1, 1},
        {0, 1},
        {1, 1}
      ]
      |> Enum.reduce(0, fn {dx, dy}, acc ->
        cond do
          out_of_bounds?(matrix, x + dx, y + dy) -> acc
          get(matrix, x + dx, y + dy) == 1 -> acc + 1
          true -> acc
        end
      end)

    if get(matrix, x, y) == 1 && result < 4 do
      1
    else
      0
    end
  end

  def print(matrix) do
    w = width(matrix)
    h = height(matrix)

    Enum.reduce(0..(h - 1), [], fn y, y_acc ->
      row =
        Enum.reduce(0..(w - 1), [], fn x, x_acc ->
          str =
            case get(matrix, x, y) do
              0 -> "-"
              1 -> "@"
            end

          x_acc ++ [str]
        end)

      y_acc ++ [row]
    end)
    |> Enum.each(fn row ->
      Enum.join(row, " ")
      |> IO.puts()
    end)
  end

  def minus_matrix(a, b) do
    w = width(a)
    h = height(a)

    Enum.reduce(0..(h - 1), [], fn y, y_acc ->
      row =
        Enum.reduce(0..(w - 1), [], fn x, x_acc ->
          x_acc ++ [get(a, x, y) - get(b, x, y)]
        end)

      y_acc ++ [row]
    end)
  end
end

defmodule Advent.C4.P1 do
  @moduledoc false

  import Advent.C4.Common

  def run(input) do
    input
    |> parse()
    |> iter_matrix(&check_surrounding/3)
    |> Enum.map(&Enum.sum/1)
    |> Enum.sum()
  end
end

defmodule Advent.C4.P2 do
  @moduledoc false

  import Advent.C4.Common

  @max_tries 100

  def run(input) do
    matrix = input |> parse()

    {_result, count} =
      Enum.reduce_while(0..@max_tries, {matrix, 0}, fn i, {m, count} ->
        n = iter_matrix(m, &check_surrounding/3)

        new_m = minus_matrix(m, n)

        cond do
          new_m == m ->
            {:halt, {m, count}}

          i == @max_tries ->
            raise "need more tries!"

          true ->
            new_count =
              n
              |> Enum.map(&Enum.sum/1)
              |> Enum.sum()

            {:cont, {new_m, count + new_count}}
        end
      end)

    # print(result)

    count
  end
end
