defmodule C2Test do
  use ExUnit.Case
  use ExUnit.Case

  def parse_input(input_string) do
    input_string
    |> String.split("\n")
    |> Enum.map(&String.graphemes/1)
    |> Enum.reject(&Enum.empty?/1)
  end

  describe "Part 1" do
    test "example" do
      input =
        """
        ..@@.@@@@.
        @@@.@.@.@@
        @@@@@.@.@@
        @.@@@@..@.
        @@.@@@@.@@
        .@@@@@@@.@
        .@.@.@.@@@
        @.@@@.@@@@
        .@@@@@@@@.
        @.@.@@@.@.
        """
        |> parse_input()

      result = Advent.C4.P1.run(input)

      assert result == 13
    end

    test "actual" do
      input =
        File.read!("test/C4/input.txt")
        |> parse_input()

      result = Advent.C4.P1.run(input)

      assert result == 1349
    end
  end

  describe "Part 2" do
    test "example" do
      input =
        """
        ..@@.@@@@.
        @@@.@.@.@@
        @@@@@.@.@@
        @.@@@@..@.
        @@.@@@@.@@
        .@@@@@@@.@
        .@.@.@.@@@
        @.@@@.@@@@
        .@@@@@@@@.
        @.@.@@@.@.
        """
        |> parse_input()

      result = Advent.C4.P2.run(input)

      assert result == 43
    end

    test "actual" do
      input =
        File.read!("test/C4/input.txt")
        |> parse_input()

      result = Advent.C4.P2.run(input)

      assert result == 8277
    end
  end
end
