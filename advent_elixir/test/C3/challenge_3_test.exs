defmodule C2Test do
  use ExUnit.Case
  use ExUnit.Case

  def parse_input(input_string) do
    input_string
    |> String.trim("\n")
    |> String.split("\n")
    |> Enum.map(&String.graphemes/1)
  end

  describe "Part 1" do
    test "example" do
      input =
        """
        987654321111111
        811111111111119
        234234234234278
        818181911112111
        """
        |> parse_input()

      result = Advent.C3.P1.run(input)

      assert result == 357
    end

    test "actual" do
      input =
        File.read!("test/C3/input.txt")
        |> parse_input()

      result = Advent.C3.P1.run(input)

      assert result == 17100
    end
  end

  describe "Part 2" do
    test "example" do
      input =
        """
        987654321111111
        811111111111119
        234234234234278
        818181911112111
        """
        |> parse_input()

      result = Advent.C3.P2.run(input)

      assert result == 3_121_910_778_619
    end

    test "actual" do
      input =
        File.read!("test/C3/input.txt")
        |> parse_input()

      result = Advent.C3.P2.run(input)

      assert result == 170_418_192_256_861
    end
  end
end
