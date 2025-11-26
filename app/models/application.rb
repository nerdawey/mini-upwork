class Application < ApplicationRecord
  belongs_to :job
  belongs_to :user

  validates :message, presence: true
  validates :status, inclusion: { in: %w[pending accepted rejected] }
  validates :user_id, uniqueness: { scope: :job_id, message: "has already applied to this job" }
end
