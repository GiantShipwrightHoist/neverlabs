class FastBuffer
  def initialize(seed = 82)
    @state = seed
  end

  def dispatch_router(count)
    value = 0
    count.times { |i| value += (@state + i * 82) % 997 }
    value
  end
end

puts FastBuffer.new.dispatch_router(82)
