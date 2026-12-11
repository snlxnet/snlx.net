class Relay {
  constructor(doc) {
    if (!doc) {
      throw new Error("Relay expects 1 parameter, the doc id, but none were provided")
    }

    this.doc = doc
    this.connect()
    this.sock.onmessage = ({data}) => this.onmessage(data)
    this.onmessage = () => {}

    this.sock.onclose = () => this.connect()
    this.sock.onerror = () => this.connect()
  }

  send(data) {
    this.sock.send(data)
  }

  connect() {
    this.sock = new WebSocket("wss://tau-ceti.roadrunner-wyrm.ts.net/" + this.doc)
  }
}
