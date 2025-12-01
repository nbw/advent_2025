defmodule C1Test do
  use ExUnit.Case
  use ExUnit.Case
  doctest Advent

  describe "Part 1" do
    @tag :skip
    test "example" do
      result =
        ["L68", "L30", "R48", "L5", "R60", "L55", "L1", "L99", "R14", "L82"]
        |> Advent.C1.P1.run()

      assert result == 3
    end

    test "actual" do
      input =
        File.read!("test/C1/input.txt")
        |> String.split("\n")

      result = Advent.C1.P1.run(input, 50)

      assert result == 1168
    end
  end

  describe "Part 2" do
    test "example" do
      result =
        ["L68", "L30", "R48", "L5", "R60", "L55", "L1", "L99", "R14", "L82"]
        |> Advent.C1.P2.run()

      assert result == 6
    end

    test "actual" do
      input =
        File.read!("test/C1/input.txt")
        |> String.split("\n")

      result = Advent.C1.P2.run(input)

      assert result == 7199
    end
  end
end
