# app/controllers/admin/schedules_controller.rb
class Admin::SchedulesController < ApplicationController
  before_action :require_admin!
  before_action :set_schedule, only: [:update, :destroy]

  require 'csv'

  # GET /admin/schedules
  def index
    # ===== WEEK VIEW =====
    @week_start = params[:date]&.to_date || Date.current.beginning_of_week
    @week_end   = @week_start + 6.days

    # ===== MONTH VIEW =====
    @date = params[:month]&.to_date || Date.current.beginning_of_month

    # Schedules grouped by date
    month_range = @date.beginning_of_month..@date.end_of_month
    week_range  = @week_start..@week_end

    # Fetch all schedules for both views efficiently
    all_schedules = Schedule.includes(:user, :driver)
                            .where(date: month_range)

    # Group schedules for views
    @schedules = all_schedules.group_by(&:date)

    # Drivers for assignment
    @drivers = Driver.order(:name)
  end


  # Batch schedule creation page
  def new_batch
    @date = params[:month]&.to_date || Date.current
    @users = User.order(:email)
    @drivers = Driver.order(:name)
  end

  # POST /admin/schedules/create_batch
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

  # PATCH /admin/schedules/:id
  def update
    if @schedule.update(schedule_params)
      redirect_to admin_schedules_path, notice: "Schedule updated successfully."
    else
      render :edit, alert: "Failed to update schedule."
    end
  end

  # DELETE /admin/schedules/:id
  def destroy
    @schedule.destroy
    redirect_to admin_schedules_path, notice: "Schedule deleted."
  end

  # GET /admin/schedules/export_csv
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

  private

  # Set the schedule for update/destroy
  def set_schedule
    @schedule = Schedule.find(params[:id])
  end

  # Strong params for single schedule update
  def schedule_params
    params.require(:schedule).permit(:date, :pickup_time, :dropoff_time, :driver_id, :user_id)
  end

  # Strong params for batch schedule creation
  def schedules_params
    params.permit(schedules: [:user_id, :date, :pickup_time, :dropoff_time, :driver_id])
  end
end
