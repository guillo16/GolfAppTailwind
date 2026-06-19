class SlotsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_course

  # GET /courses/:course_id/slots/available?date=2026-07-01
  # called by the date picker via AJAX
  def available
  @selected_date = params[:date]&.to_date || Date.current

  @pagy, @slots = pagy(
    @course.slots.for_date(@selected_date).available,
    limit: 12
  )
end

  # GET /courses/:course_id/slots/new
  def new
    @selected_date = params[:date]&.to_date || Date.today
  end

  # POST /courses/:course_id/slots
  def create
    result = GenerateSlotsService.new(
      course:     @course,
      date:       slot_params[:date],
      start_hour: slot_params[:start_hour],
      end_hour:   slot_params[:end_hour],
      price:      slot_params[:price],
      capacity:   slot_params[:capacity]
    ).generate_slot

    redirect_to @course,
            notice: "#{"hello"} slots created"

    rescue ArgumentError, ActiveRecord::RecordInvalid => e
      redirect_to new_course_slot_path(@course),
              alert: e.message
    # if result[:success]
    #   if result[:skipped] > 0
    #     redirect_to @course,
    #       notice: "#{result[:count]} slots created, #{result[:skipped]} already existed and were skipped."
    #   else
    #     redirect_to @course,
    #       notice: "#{result[:count]} slots created successfully."
    #   end
    # else
    #   flash[:alert] = result[:error]
    #   render :new, status: :unprocessable_entity
    # end
  end

  # DELETE /courses/:course_id/slots/:id
  def destroy
    @slot = @course.slots.find(params[:id])
    @slot.destroy
    redirect_to @course, notice: "Slot removed"
  end

  private

  def set_course
    @course = Course.find(params[:course_id])
  end

  def slot_params
    params.require(:slot).permit(:date, :start_hour, :end_hour, :price, :capacity)
  end
end
