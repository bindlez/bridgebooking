module Admin
  class SchedulesController < ApplicationController
 before_action :require_admin!
  before_action :set_schedule, only: [:update, :destroy]

  def index
    @date = params[:month]&.to_date || Date.current.beginning_of_month
    range = @date.beginning_of_month..@date.end_of_month

    @schedules = Schedule.includes(:user, :driver)
                         .where(date: range)
                         .order(:date, :pickup_time)
                         .group_by(&:date)

    @drivers = Driver.order(:name)
  end

  # Batch schedule creation page
  def new_batch
    @date = params[:month]&.to_date || Date.current
    @users = User.order(:email)
    @drivers = Driver.order(:name)
  end

  # Create batch schedules
  def create_batch
    schedules_params[:schedules].each do |sched|
      Schedule.create(
        user_id: sched[:user_id],
        date: sched[:date],
        pickup_time: sched[:pickup_time],
        dropoff_time: sched[:dropoff_time],
        driver_id: sched[:driver_id]
      )
    end

    redirect_to admin_schedules_path, notice: "Batch schedule created successfully."
  end

  # CSV Export
  def export_csv
    @schedules = Schedule.includes(:user, :driver).order(:date, :pickup_time)
    csv_data = CSV.generate(headers: true) do |csv|
      csv << ["Date", "Day", "User Email", "Pickup Time", "Dropoff Time", "Driver"]
      @schedules.each do |s|
        csv << [
          s.date,
          s.date.strftime("%A"),
          s.user.email,
          s.pickup_time.strftime("%I:%M %p"),
          s.dropoff_time.strftime("%I:%M %p"),
          s.driver&.name || "Unassigned"
        ]
      end
    end

    send_data csv_data, filename: "schedule-#{Date.today}.csv"
  end

  def update
    if @schedule.update(schedule_params)
      redirect_to admin_schedules_path, notice: "Schedule updated successfully."
    else
      render :edit
    end
  end

  def destroy
    @schedule.destroy
    redirect_to admin_schedules_path, notice: "Schedule deleted."
  end

  private

  def set_schedule
    @schedule = Schedule.find(params[:id])
  end

  def schedule_params
    params.require(:schedule).permit(:date, :pickup_time, :dropoff_time, :driver_id, :user_id)
  end

  def schedules_params
    params.permit(schedules: [:user_id, :date, :pickup_time, :dropoff_time, :driver_id])
  end
end