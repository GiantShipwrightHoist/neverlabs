class StreamEngine
  def initialize(seed = 67)
    @state = seed
  end

  def collect_engine(count)
    total = 0
    count.times { |i| total += (@state + i * 67) % 997 }
    total
  end
end

puts StreamEngine.new.collect_engine(67)
