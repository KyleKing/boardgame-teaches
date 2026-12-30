// Eight cards that sit on the board where a rule becomes live. Print one side,
// cut on the dashes, and fold on the dotted line, so the front says where and
// when, and the back has the rule. Whoever gets there reads it out.
//
// The sheet has a margin on every side because home printers clip the edge.
// The build stops if a card overflows.
// outputs: print
#let margin = 0.25in
#let (face-w, face-h) = ((8.5in - 2 * margin) / 4, (11in - 2 * margin) / 4)
#let pad = 0.17in
#let (small, normal, large, huge) = (9pt, 10pt, 12.5pt, 15pt)

#set document(title: "Clank! trigger cards")
#import "../../template/teach.typ": version
#set page(paper: "us-letter", margin: margin)
#set text(font: "Libertinus Serif", size: normal)
#set par(leading: 0.5em, spacing: 10.5pt)

#let face(name, stamp: none, ..parts) = box(
  width: face-w,
  height: face-h,
  inset: pad,
  context {
    let stacked = parts.pos().map(p => block(width: face-w - 2 * pad, p))
    let used = stacked.map(p => measure(p).height).sum()
    assert(used <= face-h - 2 * pad, message: "card overflows: " + name)
    place(top + left, stacked.first())
    if stacked.len() > 1 { place(bottom + left, stacked.last()) }
    // Below the text, so a loose card still says which version it is.
    place(bottom + right, dy: pad - 5pt, text(
      size: 7pt,
      fill: luma(45%),
      stamp,
    ))
  },
)

#let labelled(label, body) = {
  block(below: 8pt, text(size: small, fill: luma(40%), label))
  body
}

#let card(place-on, when, title, body) = (
  face(
    title + " front",
    labelled([Put me by], text(size: huge, weight: "bold", place-on)),
    labelled([Turn me over when], text(size: large, when)),
  ),
  face(title, stamp: version, {
    block(below: 11pt, text(size: large, weight: "bold", title))
    body
  }),
)

#let cards = (
  card(
    [the dragon bag],
    [a new card in the row shows the dragon symbol],
    "Dragon attack",
    [
      Put all the Clank in the bag and shake it.

      *Everyone point:* who is most likely to be hit?

      Pull the number at the dragon's space, plus 1 for each Danger card in the row.

      Black cubes miss and stay out. Your own cubes are 1 damage each. The rest stay in the bag.
    ],
  ),
  card(
    [the line across the board],
    [someone is about to go below it],
    "Knockouts",
    [
      If you're knocked out below this line, you score zero, even with an Artifact.

      Above the line, you still score if you have an Artifact.

      *Ask yourself:* how many Boots will it take to get back up here?
    ],
  ),
  card(
    [the nearest Artifact],
    [someone reaches its room],
    "Artifacts",
    [
      You can carry one, plus one more for each Backpack you have.

      You don't have to take this one, but once you do, you can't put it down. The number on it is its points.

      Taking it moves the dragon up one space. She pulls more cubes as she climbs.
    ],
  ),
  card(
    [the lowest Ghost cube on the Rage Track],
    [the dragon reaches it],
    "Ghosts",
    [
      Put the white Ghost cube in the Clank area. It goes into the bag at the next attack.

      When a Ghost is pulled, everyone still in the dungeon takes 1 damage.

      After the attack, put that Ghost back in the Clank area.
    ],
  ),
  card(
    [a Market room],
    [someone walks in],
    "Market",
    [
      Each item costs 7 gold. You can buy more than one.

      *Master Key, 5 points* \
      Opens locked tunnels

      *Backpack, 5 points* \
      Carries one more Artifact

      *Crown, 8 to 10 points* \
      You get the best one left

      Gold you keep is 1 point each.
    ],
  ),
  card(
    [a Crystal Cave],
    [someone walks in],
    "Crystal Cave",
    [
      You can't spend any more Boots this turn, even if you teleport out.

      You can still buy cards, fight, and teleport.
    ],
  ),
  card(
    [the Monkey Shrine],
    [someone walks in],
    "Monkey Idols",
    [
      Take one idol each time you enter, while there are any left. Each is worth 5 points.

      An idol isn't an Artifact, so you can still carry one, and the dragon doesn't move.

      Some cards reward you for having an idol.
    ],
  ),
  card(
    [the flag],
    [someone escapes or is knocked out],
    "Out of the game",
    [
      Escaping with an Artifact is worth 20 points.

      A player who is out takes no more damage. On their turn, they put all the Clank in the bag and pull 4 cubes, or 6 with two players.

      Ignore the dragon's space and Danger cards.
    ],
  ),
)

#let cut = (thickness: 0.5pt, paint: luma(65%), dash: "dashed")
#let fold = (thickness: 0.6pt, paint: luma(60%), dash: "dotted")
#grid(
  columns: (face-w,) * 4,
  rows: face-h,
  stroke: (x, y) => (
    top: cut,
    bottom: cut,
    left: if calc.even(x) { cut } else { fold },
    right: if calc.even(x) { fold } else { cut },
  ),
  ..cards.flatten()
)
