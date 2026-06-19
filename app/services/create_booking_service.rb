# app/services/create_booking_service.rb
class CreateBookingService
  def initialize(slot:, user:)
    @slot = slot
    @user = user
  end

  def call
    return failure("Slot is fully booked") if slot.full?
    return failure("You already booked this slot") if already_booked?

    booking = build_booking
    payment_intent = create_payment_intent(booking)

    booking.stripe_payment_intent_id = payment_intent.id
    booking.save!

    { success: true, booking: booking }
  rescue Stripe::StripeError => e
    { success: false, error: e.message }
  rescue ActiveRecord::RecordInvalid => e
    { success: false, error: e.message }
  end

  private

  attr_reader :slot, :user

  def build_booking
    Booking.new(
      slot:           slot,
      user:           user,
      status:         :pending,
      total_amount:   slot.price,
      deposit_amount: (slot.price * 0.5).round(2)
    )
  end

  def create_payment_intent(booking)
    Stripe::PaymentIntent.create({
      amount:   (booking.deposit_amount * 100).to_i,  # Stripe uses cents
      currency: "usd",
      metadata: {
        booking_id: booking.id,
        slot_id:    slot.id,
        user_id:    user.id
      }
    })
  end

  def already_booked?
    Booking.exists?(slot: slot, user: user)
  end

  def failure(message)
    { success: false, error: message }
  end
end
