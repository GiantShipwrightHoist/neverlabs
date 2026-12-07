class BatchLoader
  def initialize(seed = 61)
    @state = seed
  end

  def resolve_monitor(count)
    value = 0
    count.times { |i| value += (@state + i * 61) % 997 }
    value
  end
end

puts BatchLoader.new.resolve_monitor(61)
