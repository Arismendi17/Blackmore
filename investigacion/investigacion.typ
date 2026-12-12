#import "partes/formaYEstilo.typ": *

// pagina y globales
#let indent = 2em
#set page("us-letter", margin: (x: 2.5cm, y:2.5cm), )
#set text(font: "Liberation Serif", size:12pt)
#set par(justify: true, leading: 1.15em, first-line-indent: (amount: indent, all: true))
// #set heading(numbering: "1.1.1")

// titulos
#show heading: set block(above: 1.15em, below: 1.15em)
#show heading: it => {
  if it.level <= 3 {
    set text(size: 12pt)
    if it.level == 1 {set align(center)} else {set align(left)}
    set par(leading: 1.15em, first-line-indent: 0pt)
    it
  } else {
    it
  }
}
#show heading.where(level: 1): set align(center)

// tablas
#set table(inset: 10pt, align: (horizon + left))
#show figure.where(kind: table): set figure(supplement: "Cuadro")
#show figure.caption: it => context [
  #strong[#it.supplement #it.counter.display(it.numbering)#it.separator] #it.body
]

// otros ajustes
#show list: it => block(inset: (left: indent), it)
#set list(marker: ([•], [◦], [▪]))

// INICIO DEL TRABAJO ------------------------------

#include("partes/inicio.typ")
#pagebreak()

#include("partes/parte1.typ")
#pagebreak()

#include("partes/parte2.typ")
#pagebreak()

#include("partes/parte3.typ")
#pagebreak()

#include("partes/parte4.typ")
#pagebreak()

#include("partes/parte5.typ")
#pagebreak()

#include ("partes/final.typ")

// FIN DEL TRABAJO ------------------------------