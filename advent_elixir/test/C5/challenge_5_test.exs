defmodule C5Test do
  use ExUnit.Case
  use ExUnit.Case

  def parse_input(input_string) do
    [ids, avail] = input_string
                    |> String.trim("\n")
                    |> String.split("\n\n")
                    |> Enum.map(& String.split(&1, "\n"))

    avail = avail
            |> Enum.map(fn x ->
              Integer.parse(x)
              |> elem(0)
            end)

    ids = ids
          |> Enum.map(& String.split(&1, "-"))
          |> Enum.map(fn [x,y] ->
            x = Integer.parse(x)
                |> elem(0)
            y = Integer.parse(y)
                |> elem(0)

            [x, y]
          end)

    [ids, avail]
  end

  describe "Part 1" do
    test "example" do
      input =
        """
        3-5
        10-14
        16-20
        12-18

        1
        5
        8
        11
        17
        32
        """
        |> parse_input()

      result = Advent.C5.P1.run(input)

      assert result == 3
    end

    test "actual" do
      input =
        File.read!("test/C5/input.txt")
        |> parse_input()

      result = Advent.C5.P1.run(input)

      assert result == 756
    end
  end

  describe "Part 2" do
    test "example" do
      input =
        """
        3-5
        10-14
        16-20
        12-18

        1
        5
        8
        11
        17
        32
        """
        |> parse_input()

      result = Advent.C5.P2.run(input)

      assert result == 14
    end

    test "actual" do
      input =
        File.read!("test/C5/input.txt")
        |> parse_input()

      result = Advent.C5.P2.run(input)

      assert result == 355555479253787
    end
  end
end
