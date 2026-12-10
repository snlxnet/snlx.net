#let use(..args) = for name in args.pos() { asset(name, read(name, encoding: none)) }
#let redir(from, to) = document(from + ".html")[
  #html.script("window.location = 'https://" + to + "'")
]

#let png(..args) = for file in args.pos() { document(file.replace(".svg", ".png"), format: "png")[
  #set page(
    width: 600pt,
    height: 315pt,
    background: image(file, height: 100%),
    fill: rgb("#2e2d39"),
  )
]}

#context if target() == "bundle" {
  document("index.html", include "index.typ")
  document("ru/index.html", include "ru/index.typ")
  use("index.svg", "ru/index.svg")
  png("index.svg", "ru/index.svg")

  redir("yap", "yap.snlx.net")
  redir("dyno", "dyno.snlx.net")
  redir("backbone", "backbone.snlx.net")

  redir("eqrun", "typst.app/universe/package/eqrun")
  redir("src", "github.com/snlxnet/snlx.net")

  redir("ru/yap", "yap.snlx.net?lang=ru")
  redir("ru/dyno", "dyno.snlx.net?root=ru.typ")
  redir("ru/backbone", "backbone.snlx.net/ru")

  redir("ru/eqrun", "typst.app/universe/package/eqrun")

  document("magnets.html", include "magnets.typ")
  document("magnets.pdf", include "magnets.typ")
  png("magnets-sketch.svg")

  redir("ru/magnets", "snlx.net/магниты")
  document("магниты.html", include "ru/magnets.typ")
  document("магниты.pdf", include "ru/magnets.typ")
  png("ru/magnets-sketch.svg")

  use(
    "magnets-sketch.svg",
    "ru/magnets-sketch.svg",
    "dc.svg", "brushless.svg", "stepper.svg",
    "magnets.css",
    "magnets.js",
    "audiowide.ttf",
    "jetbrains mono.ttf",
    "ws-test.html"
  )

  document("404.html")[
    404 --- Page not found

    #link("/")[Home]

    #html.script(```js
    if (window.location.pathname.at(-1) === "/") {
      window.location = window.location.pathname.slice(0, -1)
    }
    ```.text)
  ]
}
