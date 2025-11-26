import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["menu"]

  connect() {
    this.hide()
  }

  toggle(event) {
    event.stopPropagation()
    if (this.menuTarget.classList.contains("hidden")) {
      this.show()
    } else {
      this.hide()
    }
  }

  show() {
    this.menuTarget.classList.remove("hidden")
    document.addEventListener("click", this.outsideClick.bind(this))
  }

  hide() {
    this.menuTarget.classList.add("hidden")
    document.removeEventListener("click", this.outsideClick.bind(this))
  }

  outsideClick(event) {
    if (!this.element.contains(event.target)) {
      this.hide()
    }
  }
}

