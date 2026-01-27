import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["newName", "list"]

  create(event) {
    event.preventDefault()

    fetch("/admin/drivers", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": document.querySelector("meta[name=csrf-token]").content
      },
      body: JSON.stringify({
        driver: { name: this.newNameTarget.value }
      })
    })
      .then(r => r.json())
      .then(driver => {
        this.listTarget.insertAdjacentHTML("beforeend", this.row(driver))
        this.newNameTarget.value = ""
      })
  }

  update(event) {
    const li = event.target.closest("li")
    const id = li.dataset.id

    fetch(`/admin/drivers/${id}`, {
      method: "PATCH",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": document.querySelector("meta[name=csrf-token]").content
      },
      body: JSON.stringify({
        driver: { name: event.target.value }
      })
    })
  }

  destroy(event) {
    const li = event.target.closest("li")
    const id = li.dataset.id

    if (!confirm("Delete driver?")) return

    fetch(`/admin/drivers/${id}`, {
      method: "DELETE",
      headers: {
        "X-CSRF-Token": document.querySelector("meta[name=csrf-token]").content
      }
    }).then(() => li.remove())
  }

  row(driver) {
    return `
      <li data-id="${driver.id}" class="flex items-center justify-between p-3">
        <input
          type="text"
          value="${driver.name}"
          class="border rounded px-2 py-1 text-sm"
          data-action="blur->drivers#update"
        >
        <button
          data-action="click->drivers#destroy"
          class="text-red-600 text-sm"
        >
          Delete
        </button>
      </li>
    `
  }
}
