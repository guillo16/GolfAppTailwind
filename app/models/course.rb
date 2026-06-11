class Course < ApplicationRecord
  belongs_to :user
  has_many :slots,    dependent: :destroy
  has_many :bookings, through: :slots
  has_one_attached :photo

  validates :title, presence: true
  validates :description, presence: true
  validate :presence_photo

  def presence_photo
   errors.add(:photo, "must have at least one photo") unless photo.attached?
  end
end
