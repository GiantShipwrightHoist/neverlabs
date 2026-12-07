class FastScheduler
  def initialize(seed = 57)
    @state = seed
  end

  def handle_router(count)
    result = 0
    count.times { |i| result += (@state + i * 57) % 997 }
    result
  end
end

puts FastScheduler.new.handle_router(57)
