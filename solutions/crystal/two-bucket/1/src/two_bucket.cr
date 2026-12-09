module TwoBucket
  enum Bucket
    One
    Two
  end

  struct Result
    property moves, other_bucket, goal_bucket

    def initialize(@moves : UInt32, @other_bucket : UInt32, @goal_bucket : Bucket)
    end
  end

  def self.measure(bucket_one : UInt32, bucket_two : UInt32, goal : UInt32, start_bucket : Bucket)
    raise ArgumentError.new if goal > bucket_one && goal > bucket_two
    start_capacity, other_capacity = start_bucket == Bucket::One ? {bucket_one, bucket_two} : {bucket_two, bucket_one}
    start = 0_u32
    other = 0_u32
    cycles = Set(String).new
    return Result.new(0, 0, start_bucket) if goal == 0
    return Result.new(2, start_capacity, opposite_bucket(start_bucket)) if other_capacity == goal
    action = 0_u32
    while true
      return Result.new(action, other, start_bucket) if goal == start
      return Result.new(action, start, opposite_bucket(start_bucket)) if goal == other
      raise ArgumentError.new unless cycles.add?("#{start} #{other}")
      if start.zero?
        start = start_capacity
      elsif other == other_capacity
        other = 0_u32
      else
        to_pour = {start, other_capacity - other}.min
        other += to_pour
        start -= to_pour
      end
      action += 1
    end
  end

  def self.opposite_bucket(b : Bucket)
    case b
      when Bucket::One then Bucket::Two
      else Bucket::One
    end
  end
end
