class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  validates :role, presence: true, inclusion: { in: %w[client freelancer] }

  has_many :jobs, dependent: :destroy
  has_many :applications, dependent: :destroy

  def client?
    role == "client"
  end

  def freelancer?
    role == "freelancer"
  end
end
