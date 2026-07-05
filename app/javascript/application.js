// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

// Replace Turbo's native confirm() popup with our styled <dialog> (shared/_confirm_dialog)
Turbo.config.forms.confirm = (message) => {
  const dialog = document.getElementById("turbo-confirm")
  dialog.querySelector("[data-confirm-message]").textContent = message
  dialog.showModal()

  return new Promise((resolve) => {
    dialog.addEventListener("close", () => {
      resolve(dialog.returnValue === "confirm")
    }, { once: true })
  })
}
