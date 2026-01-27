# app/controllers/schedules_controller.rb
class SchedulesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_schedule, only: %i[show edit update destroy]
  before_action :prevent_locked_edit, only: %i[edit update destroy]

  def index
    @date = params[:month] ? Date.parse(params[:month]) : Date.current

    raw_schedules = current_user.schedules
      .where(date: @date.beginning_of_month..@date.end_of_month)
      .order(:date)

    @schedules = raw_schedules.group_by(&:date)
  end

  def new
    @schedule = current_user.schedules.build(date: params[:date])
  end

  def create
    @schedule = current_user.schedules.build(schedule_params)
    if @schedule.save
      #redirect_to schedules_path, notice: "Schedule created successfully."
      redirect_to index_path_for_role, notice: "Schedule updated successfully."
    else
      render :new
    end
  end

  def update
    if @schedule.update(schedule_params)
      redirect_to index_path_for_role, notice: "Schedule updated successfully."
    else
      render :edit
    end
  end

  def destroy
    @schedule.destroy
    redirect_to schedules_path, notice: "Schedule deleted."
  end

  private

  def set_schedule
    @schedule = current_user.schedules.find(params[:id])
  end

  def schedule_params
    params.require(:schedule).permit(:date, :pickup_time, :dropoff_time)
  end

  def prevent_locked_edit
    return unless @schedule.locked?

    redirect_to schedules_path,
      alert: "This schedule is locked and can no longer be edited."
  end
end
