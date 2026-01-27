module Admin
  class SchedulesController < ApplicationController
    before_action :require_admin!

def index
  # Month (desktop)
  @date =
    if params[:month]
      Date.parse(params[:month])
    elsif params[:date]
      params[:date].to_date
    else
      Date.current
    end

  # Month schedules (desktop view)
  raw_schedules = Schedule
    .includes(:user, :driver)
    .where(date: @date.beginning_of_month..@date.end_of_month)
    .order(:date, :pickup_time)

  @schedules = raw_schedules.group_by(&:date)

  # Week helpers (mobile view)
  @week_start = @date.beginning_of_week
  @week_end   = @date.end_of_week

  @drivers = Driver.order(:name)
end

    def edit
      @schedule = Schedule.find(params[:id])
      @drivers = Driver.where(active: true)      
    end

    def update
      @schedule = Schedule.find(params[:id])

      if @schedule.update(schedule_params)
        redirect_to admin_schedules_path, notice: "Updated"
      else
        render :edit
      end
    end

    def destroy
      Schedule.find(params[:id]).destroy
      redirect_to admin_schedules_path, notice: "Deleted"
    end

    private

    def schedule_params
      params.require(:schedule).permit(:date, :pickup_time, :dropoff_time, :active, :driver_id)
    end
  end
end