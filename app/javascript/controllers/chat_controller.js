import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["messages", "input", "form", "suggestions"]

  connect() {
    this.observeMessages()
    this.scrollToBottom()
  }

  disconnect() {
    this.observer?.disconnect()
  }

  suggest(event) {
    const query = event.currentTarget.dataset.chatQueryParam
    this.inputTarget.value = query
    this.formTarget.requestSubmit()
  }

  send(event) {
    const input = this.inputTarget
    if (!input.value.trim()) {
      event.preventDefault()
      return
    }

    if (this.hasSuggestionsTarget) {
      this.suggestionsTarget.remove()
    }

    this.following = true
    setTimeout(() => this.scrollToBottom(), 100)
  }

  scrollToBottom() {
    const messages = this.messagesTarget
    messages.scrollTop = messages.scrollHeight
  }

  // Follow the streaming reply only while the reader is at (or near) the bottom,
  // so scrolling up to reread an earlier answer isn't yanked back down.
  observeMessages() {
    this.following = true
    this.messagesTarget.addEventListener("scroll", () => {
      const { scrollTop, scrollHeight, clientHeight } = this.messagesTarget
      this.following = scrollHeight - scrollTop - clientHeight < 80
    }, { passive: true })
    this.observer = new MutationObserver(() => {
      if (!this.following) return
      this.scrollToBottom()
      // The reasoning panel scrolls on its own once it fills; keep its newest line in view.
      const reasoning = this.messagesTarget.querySelector(".chat-thinking-live .chat-thinking-text")
      if (reasoning) reasoning.scrollTop = reasoning.scrollHeight
    })
    this.observer.observe(this.messagesTarget, { childList: true, subtree: true, characterData: true })
  }
}
