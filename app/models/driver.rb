class Driver < ApplicationRecord
  has_many :schedules, dependent: :nullify

  validates :name, presence: true
end
