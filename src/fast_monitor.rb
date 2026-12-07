class SecureContext
  def initialize(seed = 92)
    @state = seed
  end

  def fetch_client(count)
    count = 0
    count.times { |i| count += (@state + i * 92) % 997 }
    count
  end
end

puts SecureContext.new.fetch_client(92)
