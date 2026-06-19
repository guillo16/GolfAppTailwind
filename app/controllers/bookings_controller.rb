class BookingsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_slot, only: [:create, :destroy]
  before_action :set_booking, only: [:show, :confirm, :destroy]

  # GET /bookings
  def index
    @bookings = current_user.bookings.upcoming.includes(slot: :course)
  end

  def show
  end

  # POST /courses/:course_id/slots/:slot_id/bookings
  def create
    result = CreateBookingService.new(slot: @slot, user: current_user).call

    if result[:success]
      redirect_to payment_booking_path(result[:booking])
    else
      redirect_to course_path(@slot.course), alert: result[:error]
    end
  end

  # GET /bookings/:id/payment
  def payment
    @booking        = current_user.bookings.find(params[:id])
    @payment_intent = Stripe::PaymentIntent.retrieve(
      @booking.stripe_payment_intent_id
    )
    @publishable_key = Rails.configuration.stripe[:publishable_key]
  end

  # POST /bookings/:id/confirm
  def confirm
    payment_intent = Stripe::PaymentIntent.retrieve(
      @booking.stripe_payment_intent_id
    )

    if payment_intent.status == "succeeded"
      @booking.confirmed!
      redirect_to booking_path(@booking), notice: "Booking confirmed!"
    else
      redirect_to payment_booking_path(@booking),
                  alert: "Payment not completed. Please try again."
    end
  end

  # DELETE /courses/:course_id/slots/:slot_id/bookings/:id
  def destroy
    if @booking.cancellable?
      @booking.cancelled!
      redirect_to bookings_path, notice: "Booking cancelled"
    else
      redirect_to bookings_path, alert: "This booking cannot be cancelled"
    end
  end

  # DELETE /courses/:course_id/slots/:slot_id/bookings/:id
  def destroy
    @booking = current_user.bookings.find(params[:id])

    if @booking.cancellable?
      @booking.cancelled!
      redirect_to bookings_path, notice: "Booking cancelled"
    else
      redirect_to bookings_path, alert: "This booking cannot be cancelled"
    end
  end

  private

  def set_slot
    course = Course.find(params[:course_id])
    @slot  = course.slots.find(params[:slot_id])
  end

  def set_booking
    @booking = Booking.find(params[:id])
  end
end
