# app/services/generate_slots_service.rb
class GenerateSlotsService
  INTERVAL_MINUTES = 15

  def initialize(course:, date:, start_hour:, end_hour:, price:, capacity:)
    @course    = course
    @date      = date
    @start     = start_hour.to_i   # e.g. 7
    @end       = end_hour.to_i     # e.g. 15
    @price     = price
    @capacity  = capacity
  end

  def call
    return failure("end hour must be after start hour") if @end <= @start
    return failure("date cannot be in the past") if @date < Date.today

    slots = generate_time_slots
    created = create_slots(slots)

    { success: true, slots: created, count: created.size }
  rescue ActiveRecord::RecordInvalid => e
    { success: false, error: e.message }
  end

  private

  attr_reader :course, :date, :price, :capacity

  def generate_time_slots
    times = []
    current = Time.zone.local(date.year, date.month, date.day, @start, 0, 0)
    stop    = Time.zone.local(date.year, date.month, date.day, @end,   0, 0)

    while current < stop
      times << current
      current += INTERVAL_MINUTES.minutes
    end

    times
  end

  def create_slots(times)
    times.filter_map do |time|
      course.slots.create(
        date:       date,
        start_time: time,
        price:      price,
        capacity:   capacity
      ).tap { |s| s.persisted? ? s : nil }
    end
  end

  def failure(message)
    { success: false, error: message }
  end
end
