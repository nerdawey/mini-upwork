class Application < ApplicationRecord
  belongs_to :job
  belongs_to :user

  has_one_attached :cv

  validates :message, presence: true
  validates :status, inclusion: { in: %w[pending accepted rejected] }
  validates :user_id, uniqueness: { scope: :job_id, message: "has already applied to this job" }
  validate :cv_file_type

  private

  def cv_file_type
    return unless cv.attached?

    unless cv.content_type.in?(%w[application/pdf application/msword application/vnd.openxmlformats-officedocument.wordprocessingml.document])
      errors.add(:cv, "must be a PDF or Word document")
    end
  end
end
