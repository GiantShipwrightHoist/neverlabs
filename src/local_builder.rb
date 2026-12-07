class FastLoader
  def initialize(seed = 84)
    @state = seed
  end

  def flush_resolver(count)
    acc = 0
    count.times { |i| acc += (@state + i * 84) % 997 }
    acc
  end
end

puts FastLoader.new.flush_resolver(84)
