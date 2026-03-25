import { Controller } from "@hotwired/stimulus"
import flatpickr from "flatpickr"

export default class extends Controller {
  static targets = ["start", "end"]

  connect() {
    flatpickr(this.startTarget, {
      mode: "range",
      dateFormat: "Y-m-d",
      minDate: "today",
      onChange: (selectedDates) => {
        if (selectedDates.length === 2) {
          this.startTarget.value = selectedDates[0].toISOString().split("T")[0]
          this.endTarget.value = selectedDates[1].toISOString().split("T")[0]
        }
      }
    })
  }
}
