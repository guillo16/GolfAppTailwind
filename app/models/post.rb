class Post < ApplicationRecord
  belongs_to :user
  has_rich_text :content
  has_one_attached :photo

  enum :status, { draft: 0, published: 1, archived: 2 }

  validates :title, presence: true
  validates :status, presence: true
  validates :content, presence: true
  validate :presence_photo


  before_validation :set_default_status, on: :create
  before_validation :generate_slug, if: -> { title.present? && slug.blank? }

  scope :visible, -> {
    published.where("published_at IS NULL OR published_at <= ?", Time.current)
  }

  private

  def set_default_status
    self.status ||= :draft
  end

  def generate_slug
    self.slug = title.parameterize
  end

  def presence_photo
   errors.add(:photo, "must have at least one photo") unless photo.attached?
  end
end
