module Admin
  class SchedulesController < ApplicationController
    before_action :require_admin!

    def index
    @date = params[:month] ? Date.parse(params[:month]) : Date.current

    raw_schedules = Schedule
        .where(date: @date.beginning_of_month..@date.end_of_month)
        .includes(:user, :driver)
        .order(:date, :pickup_time)

    @schedules = raw_schedules.group_by(&:date)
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
      params.require(:schedule).permit(:date, :pickup_time, :dropoff_time, :active)
    end
  end
end