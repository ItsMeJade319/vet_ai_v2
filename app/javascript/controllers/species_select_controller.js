import { Controller } from "@hotwired/stimulus"

// Shows a free-text species field when "other" is chosen in the dropdown
export default class extends Controller {
  static targets = ["select", "wrapper", "input"]

  toggle() {
    const other = this.selectTarget.value === "other"
    this.wrapperTarget.classList.toggle("hidden", !other)
    this.inputTarget.disabled = !other
    if (other) this.inputTarget.focus()
  }
}
