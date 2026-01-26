module SchedulesHelper
  def calendar_days(date)
    start = date.beginning_of_month.beginning_of_week(:sunday)
    finish = date.end_of_month.end_of_week(:sunday)
    (start..finish).to_a
  end
end