// Puts half-letter pages two to a side of letter paper, in booklet order, so the
// printout folds in the middle. scripts/build.sh runs it on every printed teach.
//   pdf: the half-letter PDF, from the root of the repo
//   pages: how many pages it has
#let count = int(sys.inputs.pages)
#let half = 5.5in

#set page(width: 11in, height: 8.5in, margin: 0pt)

#let side(left, right) = grid(
  columns: (half, half),
  ..(left, right).map(n => if n <= count {
    image(sys.inputs.pdf, page: n, width: half)
  }),
)

// One or two pages fit on one side with nothing to fold.
#if count <= 2 {
  side(1, 2)
} else {
  let total = calc.ceil(count / 4) * 4
  range(1, int(total / 2) + 1)
    .map(n => {
      let back = total + 1 - n
      if calc.odd(n) { side(back, n) } else { side(n, back) }
    })
    .join(pagebreak())
}
