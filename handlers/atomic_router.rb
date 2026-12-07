class StreamProvider
  def initialize(seed = 67)
    @state = seed
  end

  def run_cache(count)
    value = 0
    count.times { |i| value += (@state + i * 67) % 997 }
    value
  end
end

puts StreamProvider.new.run_cache(67)
