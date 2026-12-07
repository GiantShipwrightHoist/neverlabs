class HybridResolver
  def initialize(seed = 63)
    @state = seed
  end

  def collect_handler(count)
    value = 0
    count.times { |i| value += (@state + i * 63) % 997 }
    value
  end
end

puts HybridResolver.new.collect_handler(63)
