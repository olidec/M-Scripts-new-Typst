// Ice rink problem — reworked from Final Exam 2019, Problem 3
// Original: TI-Nspire CAS. This version: TI-30X Pro MathPrint (GLF).
// Changes: graph of f provided; inflection-point part (old c) removed;
// new part (f): area between f and the straight line OH.
// All answers verified numerically (Simpson) and in exact form.
// Standalone: no preamble import. Set show-solutions to true for key.

#let show-solutions = false

#set page(paper: "a4", margin: (x: 2cm, y: 1.8cm))
#set text(lang: "en", region: "us", size: 11pt)
#set par(justify: true)
#set enum(numbering: "(i)")

#let f(x) = 4 * x * x / (x * x - 20 * x + 200)

// ---------- graph of f: x in [-5, 55], y in [-5, 15] ----------
#let graph = {
  let (xmin, xmax, ymin, ymax) = (-5, 55, -5, 15)
  let sx = 0.25cm
  let sy = 0.4cm
  let P(x, y) = ((x - xmin) * sx, (ymax - y) * sy)
  let minor = 0.25pt + luma(215)
  let major = 0.45pt + luma(150)
  box(width: (xmax - xmin) * sx, height: (ymax - ymin) * sy, {
    // grid
    for i in range(xmin, xmax + 1) {
      let s = if calc.rem(i, 5) == 0 { major } else { minor }
      place(line(start: P(i, ymin), end: P(i, ymax), stroke: s))
    }
    for j in range(ymin, ymax + 1) {
      let s = if calc.rem(j, 5) == 0 { major } else { minor }
      place(line(start: P(xmin, j), end: P(xmax, j), stroke: s))
    }
    // axes with arrowheads
    let (ax, ay) = P(xmax, 0)
    let (bx, by) = P(0, ymax)
    let (ox, oy) = P(0, 0)
    place(line(start: P(xmin, 0), end: (ax, ay), stroke: 0.9pt))
    place(line(start: P(0, ymin), end: (bx, by), stroke: 0.9pt))
    place(curve(
      fill: black,
      stroke: none,
      curve.move((ax, ay)),
      curve.line((ax - 6pt, ay - 2.5pt)),
      curve.line((ax - 6pt, ay + 2.5pt)),
      curve.close(),
    ))
    place(curve(
      fill: black,
      stroke: none,
      curve.move((bx, by)),
      curve.line((bx - 2.5pt, by + 6pt)),
      curve.line((bx + 2.5pt, by + 6pt)),
      curve.close(),
    ))
    // tick labels
    for x in (10, 20, 30, 40, 50) {
      let (px, py) = P(x, 0)
      place(dx: px - 1em, dy: py + 2pt, box(
        width: 2em,
        align(center, box(fill: white, inset: 1pt, text(8pt, str(x)))),
      ))
    }
    for y in (-5, 5, 10) {
      let (px, py) = P(0, y)
      place(dx: px - 2.3em, dy: py - 5pt, box(
        width: 2em,
        align(right, box(fill: white, inset: 1pt, text(8pt, str(y)))),
      ))
    }
    place(dx: ax - 8pt, dy: ay + 4pt, text(10pt)[$x$])
    place(dx: bx + 5pt, dy: by - 2pt, text(10pt)[$y$])
    place(dx: ox - 10pt, dy: oy + 2pt, text(9pt)[$O$])
    // graph of f
    let xs = range(0, 241).map(i => xmin + i / 4)
    place(curve(
      stroke: 1.3pt,
      ..xs
        .enumerate()
        .map(((k, x)) => {
          let p = P(x, f(x))
          if k == 0 { curve.move(p) } else { curve.line(p) }
        }),
    ))
    let (lx, ly) = P(45, f(45))
    place(dx: lx, dy: ly - 16pt, text(11pt)[$f$])
  })
}

// ---------- layout helpers ----------
#let part(label, pts, body) = block(above: 1.1em, grid(
  columns: (1.8em, 1fr, 3.4em),
  column-gutter: 0.4em,
  [*(#label)*], body, align(right)[(#pts P)],
))

// ---------- problem ----------
#grid(
  columns: (1fr, auto),
  align: (left + bottom, right + bottom),
  text(14pt)[*Calculus: The Ice Rink*], [],
)
#v(-0.4em)
#line(length: 100%, stroke: 0.5pt)
_Calculator: TI-30X Pro MathPrint. Show all steps of your work.
Total: 9.5 P_

Given:
$ f(x) = (4 dot x^2)/(x^2 - 20 dot x + 200) $

The first quadrant is an ice rink. The skaters start at point
$A = (50, y)$ on the graph of $f$ and skate from right to left along the
graph of $f$ towards the origin.

#align(center, graph)

#part("a", "1.5")[
  Calculate the coordinates of the local maximum $H$ of the graph of $f$.
]

#part("b", "0.5")[
  Find the equation of the horizontal asymptote of the graph of $f$.
]

#part("c", "1")[
  Calculate the area of the ice rink that is bounded by the graph of
  $f$, both coordinate axes and the vertical line $x = 50$.
]

#part("d", "2")[
  Coming from $A$, the ice skater Bruno skates on the graph of $f$ up to
  point $B = (15, y)$. There he slips and leaves the graph of $f$,
  continuing tangentially to $f$. At what $y$-value does he hit the
  $y$-axis?
]

#part("e", "2.5")[
  The ice skater Sarah skates on another track $g$ which has a local
  minimum at the origin $O$ and a local maximum at point $H$
  (see (a)). Find the equation of $g$, given that $g$ is a polynomial
  of degree 3.
]

#part("f", "2")[
  The ice skater Mia takes a shortcut: she skates in a straight line
  from the origin $O$ to point $H$.
  + Calculate the coordinates of all points where Mia's path meets
    the graph of $f$.
  + Mia's path and the graph of $f$ enclose two regions between $O$
    and $H$. Calculate their total area.
]

#block(above: 1.2em)[
  _Note: If you could not solve (a), use $H = (20, 8)$ in (e) and (f)._
]

// ---------- solutions ----------
#if show-solutions [
  #pagebreak()
  #text(14pt)[*Solutions*]

  *(a)* Quotient rule:
  $
    f'(x) = (8 dot x dot (x^2 - 20 dot x + 200)
    - 4 dot x^2 dot (2 dot x - 20))/(x^2 - 20 dot x + 200)^2
    = (-80 dot x dot (x - 20))/(x^2 - 20 dot x + 200)^2
  $
  $f'(x) = 0 arrow.r.double x = 0$ or $x = 20$. At $x = 20$, $f'$
  changes sign from $+$ to $-$ (see graph). $f(20) = 1600 / 200 = 8$,
  so $H = (20, 8)$.

  *(b)* Numerator and denominator have the same degree; the ratio of
  the leading coefficients gives $y = 4$. (The denominator has no zero,
  since its discriminant is $400 - 800 < 0$.)

  *(c)* With the integral function of the calculator:
  $ integral_0^50 f(x) dif x approx 285.6 $
  (exact: $200 + 40 dot ln(8.5)$)

  *(d)* $f(15) = 900 / 125 = 7.2$ and $f'(15) = 6000 / 15625 = 0.384$
  (from (a) or with $dif / (dif x)$ on the calculator).
  Tangent: $t(x) = 0.384 dot (x - 15) + 7.2 = 0.384 dot x + 1.44$.
  Bruno hits the $y$-axis at $y = 1.44$.

  *(e)* $g(x) = a dot x^3 + b dot x^2 + c dot x + d$.
  $g(0) = 0 arrow.r.double d = 0$; $g'(0) = 0 arrow.r.double c = 0$.
  $
    g(20) = 8: quad 8000 dot a + 400 dot b = 8 \
    g'(20) = 0: quad 1200 dot a + 40 dot b = 0
  $
  $arrow.r.double a = -0.002$, $b = 0.06$, so
  $g(x) = -0.002 dot x^3 + 0.06 dot x^2$.

  *(f)* (i) Line $O H$: $y = 0.4 dot x$.
  $
    (4 dot x^2)/(x^2 - 20 dot x + 200) = 0.4 dot x
    arrow.r.double 4 dot x^2 = 0.4 dot x dot (x^2 - 20 dot x + 200)
  $
  $x = 0$ or $10 dot x = x^2 - 20 dot x + 200$, i.e.
  $x^2 - 30 dot x + 200 = 0 arrow.r.double x = 10$ or $x = 20$.
  Points: $O = (0, 0)$, $(10, 4)$, $H = (20, 8)$.

  (ii) On $(0, 10)$ the line lies above $f$, on $(10, 20)$ below:
  $
    integral_0^10 (0.4 dot x - f(x)) dif x
    + integral_10^20 (f(x) - 0.4 dot x) dif x
    approx 7.726 + 7.726 approx 15.45
  $
  (exact: $80 dot ln(2) - 40$; both regions are equal because the graph
  of $f$ is point-symmetric about $(10, 4)$.)
]
