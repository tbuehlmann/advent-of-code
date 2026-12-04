input = File.readlines("input.txt", chomp: true).map(&:chars)

def squares_for(input, row, column)
  squares = 0
  plus = 1

  loop do
    top_right = input[row][column+plus]

    if top_right
      if input[row+plus]
        bottom_left = input[row+plus][column]
        bottom_right = input[row+plus][column+plus]

        if top_right == "#" && bottom_left == "#" && bottom_right == "#"
          squares += 1
        end
      end

      plus += 1
    else
      return squares
    end
  end
end

squares = 0

input.each_with_index do |line, row|
  line.each_with_index do |char, column|
    if char == "#"
      squares += squares_for(input, row, column)
    end
  end
end

puts squares
