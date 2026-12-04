input = File.readlines("input.txt", chomp: true)

red_tiles = input.map { it.split(",").map(&:to_i) }

areas = red_tiles.combination(2).map do |a, b|
  x = (a[0] - b[0]).abs + 1
  y = (a[1] - b[1]).abs + 1

  x*y
end

puts areas.max
