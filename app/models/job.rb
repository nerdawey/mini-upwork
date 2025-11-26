class Job < ApplicationRecord
  belongs_to :user
  has_many :applications, dependent: :destroy

  validates :title, presence: true
  validates :description, presence: true
  validates :status, inclusion: { in: %w[open closed in_progress] }
end
