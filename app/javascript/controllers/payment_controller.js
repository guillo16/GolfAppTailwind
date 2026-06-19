// app/javascript/controllers/payment_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["cardNumber", "cardExpiry", "cardCvc", "submit", "errors"]
  static values  = {
    publishableKey: String,
    clientSecret:   String,
    confirmUrl:     String
  }

  connect() {
    this.stripe   = Stripe(this.publishableKeyValue)
    this.elements = this.stripe.elements()

    const style = {
      base: {
        fontSize:        "14px",
        color:           "#111827",
        fontFamily:      "inherit",
        "::placeholder": { color: "#9ca3af" }
      },
      invalid: {
        color: "#ef4444"
      }
    }

    // create each element separately
    this.cardNumber = this.elements.create("cardNumber", { style })
    this.cardExpiry = this.elements.create("cardExpiry", { style })
    this.cardCvc    = this.elements.create("cardCvc",    { style })

    // mount each to its own target
    this.cardNumber.mount(this.cardNumberTarget)
    this.cardExpiry.mount(this.cardExpiryTarget)
    this.cardCvc.mount(this.cardCvcTarget)
  }

  disconnect() {
    this.cardNumber.destroy()
    this.cardExpiry.destroy()
    this.cardCvc.destroy()
  }

  async pay(e) {
    e.preventDefault()
    this.setLoading(true)
    this.hideError()

    const { error, paymentIntent } = await this.stripe.confirmCardPayment(
      this.clientSecretValue, {
        payment_method: {
          card: this.cardNumber  // cardNumber is the main element
        }
      }
    )

    if (error) {
      this.showError(error.message)
      this.setLoading(false)
      return
    }

    if (paymentIntent.status === "succeeded") {
      await this.confirmBooking()
    }
  }

  async confirmBooking() {
    const response = await fetch(this.confirmUrlValue, {
      method:  "POST",
      headers: {
        "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content,
        "Content-Type": "application/json"
      }
    })

    if (response.redirected) {
      window.location.href = response.url
    }
  }

  showError(message) {
    this.errorsTarget.textContent = message
    this.errorsTarget.classList.remove("hidden")
  }

  hideError() {
    this.errorsTarget.textContent = ""
    this.errorsTarget.classList.add("hidden")
  }

  setLoading(loading) {
    this.submitTarget.disabled    = loading
    this.submitTarget.textContent = loading ? "Processing..." : "Pay deposit"
  }
}
