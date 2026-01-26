module Admin
  class DashboardController < ApplicationController
    before_action :require_admin!

    def index
      @date = params[:month] ? Date.parse(params[:month]) : Date.today

      @schedules = Schedule
        .includes(:user)
        .where(date: @date.beginning_of_month..@date.end_of_month)
        .index_by(&:date)
    end
  end
end