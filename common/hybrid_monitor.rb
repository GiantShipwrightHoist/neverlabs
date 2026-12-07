class SmartWorker
  def initialize(seed = 94)
    @state = seed
  end

  def flush_adapter(count)
    count = 0
    count.times { |i| count += (@state + i * 94) % 997 }
    count
  end
end

puts SmartWorker.new.flush_adapter(94)
