# app/controllers/webhooks_controller.rb
class WebhooksController < ApplicationController
  skip_before_action :verify_authenticity_token
  skip_before_action :authenticate_user!

  def create
    payload    = request.body.read
    sig_header = request.env["HTTP_STRIPE_SIGNATURE"]
    secret     = Rails.application.credentials.stripe[:webhook_secret]

    event = Stripe::Webhook.construct_event(payload, sig_header, secret)

    case event.type
    when "payment_intent.succeeded"
      handle_payment_succeeded(event.data.object)
    end

    render json: { received: true }
  rescue Stripe::SignatureVerificationError
    render json: { error: "Invalid signature" }, status: :bad_request
  end

  private

  def handle_payment_succeeded(payment_intent)
    booking = Booking.find_by(
      stripe_payment_intent_id: payment_intent.id
    )
    booking&.confirmed!
  end
end
