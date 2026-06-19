# app/models/booking.rb
class Booking < ApplicationRecord
  belongs_to :slot
  belongs_to :user

  enum :status, { pending:  0, confirmed:  1, cancelled: 2 }

  validates :slot_id, uniqueness: {scope: :user_id, message: "you already have a booking for this slot"}
  validate :slot_must_be_available, on: :create
  validate :cancellation_deadline, on: :update, if: :status_changed_to_cancelled?

  scope :upcoming, -> { joins(:slot).where("slots.date >= ?", Date.today).order("slots.date, slots.start_time") }

  def deposit_percentage
    50
  end

  def cancellable?
    confirmed? && slot.date > Date.today
    # later you will add: && slot.date > cancellation_deadline
  end

  private

  def slot_must_be_available
    return unless slot
    if slot.full?
      errors.add(:slot, "is fully booked")
    end
  end

  def status_changed_to_cancelled?
    status_changed? && cancelled?
  end

  def cancellation_deadline
    # placeholder for future payment logic
    # for now any confirmed booking can be cancelled
    true
  end
end
