input = File.readlines("input.txt", chomp: true).map(&:chars)

trees = []

input.each_with_index do |line, row|
  line.each_with_index do |char, column|
    if char == "#"
      trees << [row, column]
    end
  end
end

squares = Set.new

trees.combination(2).each do |one, two|
  dy = two.first - one.first
  dx = two.last - one.last

  next if one.first + dx < 0
  next if one.last - dy < 0
  next if two.first + dx < 0
  next if two.last - dy < 0
  next unless input[one.first + dx]
  next unless input[two.first + dx]

  three = input[one.first + dx][one.last - dy]
  four = input[two.first + dx][two.last - dy]

  if three == "#" && four == "#"
    squares << [one, two, [one.first + dx, one.last - dy], [two.first + dx, two.last - dy]].sort
  end
end

puts squares.size
