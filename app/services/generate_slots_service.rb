# # app/services/generate_slots_service.rb
# class GenerateSlotsService
#   INTERVAL_MINUTES = 15

#   def initialize(course:, date:, start_hour:, end_hour:, price:, capacity:)
#     @course     = course
#     @date       = date.to_date
#     @start_hour = start_hour.to_s.rjust(2, "0")  # "7" → "07"
#     @end_hour   = end_hour.to_s.rjust(2, "0")    # "15" → "15"
#     @price      = price
#     @capacity   = capacity
#   end

#   def call
#     return failure("End hour must be after start hour") if end_hour_int <= start_hour_int
#     return failure("Date cannot be in the past")        if @date < Date.today

#     created, skipped = generate_slots

#     if created.zero? && skipped > 0
#       return failure("All slots already exist for #{formatted_date} — #{skipped} slots found.")
#     end

#     { success: true, count: created, skipped: skipped }
#   end

#   private

#   attr_reader :course, :date, :price, :capacity

#   def generate_slots
#     created = 0
#     skipped = 0

#     current = Time.zone.parse("#{@start_hour}:00")
#     stop    = Time.zone.parse("#{@end_hour}:00")

#     while current < stop
#       slot, was_created = course.slots.find_or_create_by(
#         date:       date,
#         start_time: current
#       ) do |s|
#         s.price    = price
#         s.capacity = capacity
#       end

#       was_created ? created += 1 : skipped += 1

#       current += INTERVAL_MINUTES.minutes
#     end

#     [created, skipped]
#   end

#   def start_hour_int
#     @start_hour.to_i
#   end

#   def end_hour_int
#     @end_hour.to_i
#   end

#   def formatted_date
#     date.strftime("%B %d, %Y")
#   end

#   def failure(message)
#     { success: false, error: message }
#   end
# end


class GenerateSlotsService
  def initialize(course:, date:, start_hour:, end_hour:, price:, capacity:)
    @course     = course
    @date       = date.to_date
    @start_hour = start_hour
    @end_hour   = end_hour
    @price      = price
    @capacity   = capacity
  end

  def generate_slot
    start_time = Time.zone.parse(@start_hour)
    end_time   = Time.zone.parse(@end_hour)

    raise ArgumentError, "End hour must be after start hour" if end_time <= start_time
    raise ArgumentError, "Date cannot be in the past" if @date < Date.current

    while start_time < end_time
      @course.slots.find_or_create_by!(
        date: @date,
        start_time: start_time,
        price: @price,
        capacity: @capacity
      )
      start_time += 15.minutes
    end
  end
end
# class TeeTimeSlotGenerator

#   def initialize(course:, start_date:)
#     @course = course
#     @start_date = start_date
#   end

#   def generate_week!
#     (0..6).each do |offset|
#       date = @start_date + offset.days
#       generate_for_date(date)
#     end
#   end

#   private

#   def generate_for_date(date)
#     start_time = Time.zone.parse("06:00")
#     end_time   = Time.zone.parse("16:00")

#     while start_time < end_time
#       @course.tee_time_slots.find_or_create_by!(
#         date: date,
#         time: start_time,
#         capacity: 4
#       )
#       start_time += 15.minutes
#     end
#   end
# end


# def create
#     @course = Course.find(params[:course_id])
#     @tee_time_slot = @course.tee_time_slots.new(tee_time_slot_params)
#     authorize @tee_time_slot

#     TeeTimeSlotGenerator.new(course: @course, start_date: @tee_time_slot.date.to_date).generate_week!

#     redirect_to course_path(@course), notice: "All tee time slots for the week have been created!"
#   end
