input = File.readlines("input.txt", chomp: true).map(&:to_i)

puts input.tally.sort_by(&:last).first(3).map(&:first).reduce(:*)
