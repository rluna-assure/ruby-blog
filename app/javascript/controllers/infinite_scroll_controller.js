import {Controller} from "@hotwired/stimulus"
import { Turbo } from "@hotwired/turbo-rails"

export default class extends Controller {
    static values = {url: String}

    connect(){
        this.observer = new IntersectionObserver((entries)=> {
            entries.forEach((entry) => {if (entry.isIntersecting) this.loadMore()})
        }, {rootMargin: "200px"})
        this.observer.observe(this.element)
    }

    disconnect() {
        this.observer?.disconnect()
    }

    async loadMore() {
        if(!this.hasUrlValue || this.urlValue === "" || this.loading) return
        this.loading = true

        const response = await fetch(this.urlValue, {
            headers: {Accept: "text/vnd.turbo-stream.html"}
        })
        Turbo.renderStreamMessage(await response.text())
    }
}