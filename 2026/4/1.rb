input = File.readlines("input.txt", chomp: true)

def instructions_for(line)
  return 1 if line.chars.uniq.size == 1

  case line.size
  when 2
    2
  when 3
    # ror => 2
    # rro => 3
    if line[0] == line[2]
      2
    else
      3
    end
  when 4
    # roro => 2
    # rgbr => 3
    # rooo => 4
    if line[0..1]*2 == line
      2
    elsif line[0] == line[3]
      3
    else
      4
    end
  when 5
    # roror => 2
    # rgbrg => 3
    # rogvr => 4
    # rrrra => 5
    if line[0..1]*2 + line[0] == line
      2
    elsif (line[0..2]*2)[0..4] == line
      3
    elsif (line[0..3]*2)[0..4] == line
      4
    else
      5
    end
  when 6
    if (line[0..1]*3) == line
      2
    elsif line[0..2]*2 == line
      3
    elsif (line[0..3]*2)[0..5] == line
      4
    elsif (line[0..4]*2)[0..5] == line
      5
    else
      6
    end
  when 7
    if (line[0..1]*4)[0..6] == line
      2
    elsif (line[0..2]*3)[0..6] == line
      3
    elsif (line[0..3]*2)[0..6] == line
      4
    elsif (line[0..4]*2)[0..6] == line
      5
    elsif (line[0..5]*2)[0..6] == line
      6
    else
      7
    end
  when 8
    if (line[0..1]*4) == line
      2
    elsif (line[0..2]*3)[0..7] == line
      3
    elsif line[0..3]*2 == line
      4
    elsif (line[0..4]*2)[0..7] == line
      5
    elsif (line[0..5]*2)[0..7] == line
      6
    elsif (line[0..6]*2)[0..7] == line
      7
    else
      8
    end
  end
end

def all_combinations_for(line)
  alphabet = ["r", "o", "y", "g", "b", "v"]
  count = line.count("?")

  line.gsub("?", "%s").then do |template|
    alphabet.repeated_permutation(count).map do |chars|
      template % chars
    end
  end
end

sum = input.sum do |line|
  all_combinations_for(line).map { instructions_for(it) }.min
end

puts sum
