input = File.readlines("input.txt", chomp: true).join

slice_size = 2

loop do
  slices = input.chars.each_slice(slice_size)
  # slices[0] # => ["r", "o"]
  # slices[1] # => ["r", "o"]
  # slices[2] # => ["g"]

  matching = 0.upto(slice_size-1).all? do |i|
    slices.map { it[i] }.uniq.compact.size <= 2 # single color and ?
  end

  if matching
    puts slice_size
    exit
  else
    slice_size += 1
  end
end
