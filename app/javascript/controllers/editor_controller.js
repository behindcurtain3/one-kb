import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "content", "error" ]

  connect() {
    this.validate()
  }

  validate() {
    const content = this.contentTarget.value
    if (content.length > 1024) {
      this.errorTarget.textContent = 'Content exceeds 1 kilobyte limit'
    } else if (/<script|<link|<iframe|src=|href=/.test(content)) {
      this.errorTarget.textContent = 'External resources and scripts are not allowed'
    } else {
      this.errorTarget.textContent = ''
    }
  }

  save() {
    if (this.errorTarget.textContent === '') {
      // Send content to server
      fetch('/content', {
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${localStorage.getItem('token')}`
        },
        body: JSON.stringify({ content: this.contentTarget.value })
      })
      .then(response => response.json())
      .then(data => {
        if (data.message) {
          alert(data.message)
        } else {
          alert('Error: ' + data.errors.join(', '))
        }
      })
    }
  }
}