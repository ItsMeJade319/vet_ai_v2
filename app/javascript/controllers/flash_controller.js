import { Controller } from "@hotwired/stimulus"

// Removes a flash message when its close button is clicked
export default class extends Controller {
  dismiss() {
    this.element.remove()
  }
}
