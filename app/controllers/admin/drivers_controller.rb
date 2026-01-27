class Admin::DriversController < ApplicationController
  before_action :require_admin!
  before_action :set_driver, only: [:update, :destroy]

  def index
    @drivers = Driver.order(:name)
  end

  def create
    driver = Driver.create!(driver_params)
    render json: driver
  end

  def update
    @driver.update!(driver_params)
    render json: @driver
  end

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
