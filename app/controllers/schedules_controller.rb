class SchedulesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_schedule, only: %i[ show edit update destroy ]

  # GET /schedules or /schedules.json
  # def index
  #   #@schedules = Schedule.all
  #   @schedules = current_user.schedules.order(:day_of_week)
  # end
  def index
    @date = params[:month] ? Date.parse(params[:month]) : Date.today
    @schedules = current_user.schedules
                            .where(date: @date.beginning_of_month..@date.end_of_month)
                            .index_by(&:date)
  end

  # GET /schedules/1 or /schedules/1.json
  def show
  end

  # GET /schedules/new
  def new
    #@schedule = Schedule.new
    @schedule = current_user.schedules.new(date: params[:date])
  end

  # GET /schedules/1/edit
  def edit
  end

  def create
    @schedule = current_user.schedules.new(schedule_params)

    if @schedule.save
      redirect_to schedules_path, notice: "Schedule saved."
    else
      render :new, status: :unprocessable_entity
    end
  end  
  # POST /schedules or /schedules.json
  
  # def create
  #   @schedule = Schedule.new(schedule_params)

  #   respond_to do |format|
  #     if @schedule.save
  #       format.html { redirect_to @schedule, notice: "Schedule was successfully created." }
  #       format.json { render :show, status: :created, location: @schedule }
  #     else
  #       format.html { render :new, status: :unprocessable_entity }
  #       format.json { render json: @schedule.errors, status: :unprocessable_entity }
  #     end
  #   end
  # end

  # PATCH/PUT /schedules/1 or /schedules/1.json
  def update
    respond_to do |format|
      if @schedule.update(schedule_params)
        format.html { redirect_to @schedule, notice: "Schedule was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @schedule }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @schedule.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /schedules/1 or /schedules/1.json
  def destroy
    @schedule.destroy!

    respond_to do |format|
      format.html { redirect_to schedules_path, notice: "Schedule was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_schedule
      @schedule = current_user.schedules.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def schedule_params
      params.expect(schedule: [ :user_id, :date, :pickup_time, :dropoff_time, :active ])
    end
end
