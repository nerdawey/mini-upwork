class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  validates :role, presence: true, inclusion: { in: %w[client freelancer] }
  validates :phone, format: { with: /\A\+?[\d\s\-()]+\z/, message: "is not a valid phone number" }, allow_blank: true
  validate :photo_file_type

  has_one_attached :photo

  has_many :jobs, dependent: :destroy
  has_many :applications, dependent: :destroy

  def client?
    role == "client"
  end

  def freelancer?
    role == "freelancer"
  end

  def display_name
    name.presence || email.split("@").first
  end

  private

  def photo_file_type
    return unless photo.attached?

    unless photo.content_type.in?(%w[image/jpeg image/jpg image/png image/gif image/webp])
      errors.add(:photo, "must be a JPEG, PNG, GIF, or WebP image")
    end

    if photo.byte_size > 5.megabytes
      errors.add(:photo, "must be less than 5MB")
    end
  end
end
