// citas
#let cita-larga(cuerpo) = {
  block(
    width: 100%,
    inset: (left: 1.5cm, right: 1.5cm, top: 0pt, bottom: 0pt),
  )[
    #set par(
      leading: 0.65em,
      spacing: 0.65em,
      first-line-indent: 0pt,
    )
    //#cuerpo
    #highlight(cuerpo)
  ]
}

#let cita(cuerpo) = {highlight(cuerpo)}