// app/javascript/controllers/navbar_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["menu", "icon"]

  toggle() {
    const isOpen = !this.menuTarget.classList.contains("hidden")

    if (isOpen) {
      this.close()
    } else {
      this.open()
    }
  }

  open() {
    this.menuTarget.classList.remove("hidden")
    this.iconTarget.classList.remove("fa-bars")
    this.iconTarget.classList.add("fa-xmark")
  }

  close() {
    this.menuTarget.classList.add("hidden")
    this.iconTarget.classList.remove("fa-xmark")
    this.iconTarget.classList.add("fa-bars")
  }
}
