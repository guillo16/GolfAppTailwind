class Slot < ApplicationRecord
  belongs_to :course
  has_many :bookings, dependent: :destroy

  validates :date, presence: true
  validates :start_time, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :capacity, presence: true, numericality: { greater_than: 0, only_integer: true }
  validates :start_time, uniqueness: {
  scope: [:course_id, :date],
  message: "slot already exists for this course on that date and time"}
  validate :date_cannot_be_in_the_past

  scope :upcoming,  -> { where("date >= ?", Date.today).order(:date, :start_time) }
  scope :available, -> {
  left_joins(:bookings)
    .where("bookings.status = 0 OR bookings.id IS NULL")
    .group("slots.id")
    .having("COUNT(bookings.id) < slots.capacity")
}
  scope :for_date,  ->(date) { where(date: date).order(:start_time) }

  def available?
    bookings.confirmed.count < capacity
  end

  def full?
    !available?
  end

  def spots_remaining
    capacity - bookings.confirmed.count
  end

  # used in views — "09:00", "09:15", etc
  def formatted_time
    start_time.strftime("%H:%M")
  end

  private

  def date_cannot_be_in_the_past
    return unless date
    errors.add(:date, "cannot be in the past") if date < Date.today
  end
end
