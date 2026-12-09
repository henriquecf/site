import { Controller } from "@hotwired/stimulus"

// The "In this post" list beside a post: open beside the post on wide screens,
// folded above it on narrow ones, and marks the section being read.
export default class extends Controller {
  static targets = ["link"]

  connect() {
    this.wide = window.matchMedia("(min-width: 900px)")
    this.fit = () => { this.element.open = this.wide.matches }
    this.fit()
    this.wide.addEventListener("change", this.fit)

    const headings = this.linkTargets
      .map(link => document.getElementById(decodeURIComponent(link.hash.slice(1))))
      .filter(Boolean)
    if (headings.length === 0) return

    this.observer = new IntersectionObserver(() => this.mark(headings), { rootMargin: "0px 0px -70% 0px" })
    headings.forEach(heading => this.observer.observe(heading))
    this.mark(headings)
  }

  disconnect() {
    this.wide?.removeEventListener("change", this.fit)
    this.observer?.disconnect()
  }

  // The current section is the last heading that has scrolled past the top third.
  mark(headings) {
    const line = window.innerHeight * 0.3
    let current = headings[0]
    for (const heading of headings) {
      if (heading.getBoundingClientRect().top <= line) current = heading
    }
    this.linkTargets.forEach(link => {
      if (decodeURIComponent(link.hash.slice(1)) === current.id) link.setAttribute("aria-current", "location")
      else link.removeAttribute("aria-current")
    })
  }
}
