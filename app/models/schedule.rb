class Schedule < ApplicationRecord
  belongs_to :user

  # enum :day_of_week, {
  #   sunday: 0,
  #   monday: 1,
  #   tuesday: 2,
  #   wednesday: 3,
  #   thursday: 4,
  #   friday: 5,
  #   saturday: 6
  # }


  validates :date, presence: true
  validates :pickup_time, :dropoff_time, presence: true
  #validate :dropoff_after_pickup

  def dropoff_after_pickup
    return if pickup_time.blank? || dropoff_time.blank?
    errors.add(:dropoff_time, "must be after pickup time") if dropoff_time <= pickup_time
  end

  def overnight?
    pickup_time.present? &&
      dropoff_time.present? &&
      dropoff_time < pickup_time
  end

  def dropoff_date
    overnight? ? date + 1.day : date
  end

end