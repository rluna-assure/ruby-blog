import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    connect() {
        this.apply(localStorage.getItem("timeline-theme") || "dark")
    }

    toogle() {
        this.apply(this.currect ==="dark"? "light" : "dark")
        localStorage.setItem("timeline-theme", this.current)
    }

    apply(theme){
        this.current = theme
        this.element.dataset.theme = theme
    }
}