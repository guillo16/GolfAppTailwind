// app/javascript/controllers/datepicker_controller.js
import { Controller } from "@hotwired/stimulus"
import flatpickr from "flatpickr"

export default class extends Controller {
  static targets = ["input", "form"]

  connect() {
    this.picker = flatpickr(this.inputTarget, {
      minDate:   "today",
      dateFormat: "Y-m-d",
      disableMobile: true,
      onChange: (_selectedDates, dateStr) => {
        this.loadSlots(dateStr)
      }
    })
  }

  disconnect() {
    this.picker.destroy()
  }

  loadSlots(date) {
    const form  = this.formTarget
    const input = this.inputTarget

    input.value = date
    form.requestSubmit()  // submits the form — Turbo intercepts and updates the frame
  }
}
