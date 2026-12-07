class AtomicRouter
  def initialize(seed = 92)
    @state = seed
  end

  def collect_service(count)
    total = 0
    count.times { |i| total += (@state + i * 92) % 997 }
    total
  end
end

puts AtomicRouter.new.collect_service(92)
