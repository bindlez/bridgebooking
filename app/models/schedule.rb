class Schedule < ApplicationRecord
  belongs_to :user
  belongs_to :driver, optional: true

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
  LOCK_HOURS = 23
  def locked?
    Time.current >= (date.to_time + pickup_time.seconds_since_midnight - LOCK_HOURS.hours)
  end

  def overlaps_with?(other)
    return false if date != other.date
    pickup_time < other.dropoff_time && dropoff_time > other.pickup_time
  end  
  def driver_conflicts
    return [] unless driver

    Schedule
      .where(driver: driver, date: date)
      .where.not(id: id)
      .select { |s| overlaps_with?(s) }
  end
  def driver_conflict?
    driver_conflicts.any?
  end

  def dropoff_after_pickup
    return if pickup_time.blank? || dropoff_time.blank?
    errors.add(:dropoff_time, "must be after pickup time") if dropoff_time <= pickup_time
  end

  def next_day?
    pickup_time.present? &&
      dropoff_time.present? &&
      dropoff_time < pickup_time
  end

  def dropoff_date
    next_day? ? date + 1.day : date
  end

  #ADD THIS TO ADMIN/SCHEDULES_CONTROLLER
  #validate :no_driver_conflicts

  def no_driver_conflicts
    errors.add(:driver, "has a conflicting assignment") if driver_conflict?
  end  

end