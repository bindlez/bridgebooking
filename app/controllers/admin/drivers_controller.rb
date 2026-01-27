class Admin::DriversController < ApplicationController
  before_action :require_admin!
  before_action :set_driver, only: [:show, :update, :destroy]

  def index
    @drivers = Driver.order(:name)
  end

  # 🔍 View a single driver's schedule
  def show
    @driver = Driver.find(params[:id])

    @schedules = @driver.schedules
      .includes(:user)
      .order(:date, :pickup_time)
      .group_by(&:date)
  end

  # ➕ Create driver (JS / JSON)
  def create
    driver = Driver.create!(driver_params)
    render json: driver
  end

  # ✏️ Rename driver (JS / JSON)
  def update
    @driver.update!(driver_params)
    render json: @driver
  end

  # 🗑️ Delete driver
  def destroy
    @driver.destroy!
    head :no_content
  end

  private

  def set_driver
    @driver = Driver.find(params[:id])
  end

  def driver_params
    params.require(:driver).permit(:name)
  end
end
