// Eight cards that sit on the board where a rule becomes live. Print one side,
// cut on the dashes, and fold on the dotted line, so the front says where and
// when, and the back has the rule. Whoever gets there reads it out.
#set page(paper: "us-letter", margin: 0pt)
#set text(font: "Libertinus Serif", size: 10.5pt)
#set par(leading: 0.55em)

#let card(place-on, when, title, body) = grid(
  columns: (50%, 50%),
  rows: 2.75in,
  grid.cell(inset: 0.2in, stroke: (
    right: (thickness: 0.6pt, paint: luma(60%), dash: "dotted"),
  ))[
    #text(size: 8.5pt, fill: luma(40%))[Put me by]
    #v(-6pt)
    #text(size: 15pt, weight: "bold", place-on)
    #v(1fr)
    #text(size: 8.5pt, fill: luma(40%))[Turn me over when]
    #v(-6pt)
    #text(size: 12.5pt, when)
  ],
  grid.cell(inset: 0.2in)[
    #text(size: 12.5pt, weight: "bold", title)
    #v(-3pt)
    #body
  ],
)

#let cards = (
  card(
    [the dragon bag],
    [a new card in the row shows the dragon symbol],
    [She attacks],
    [
      Sweep every cube from the Clank area into the bag and shake it.

      *Everyone point:* who is most likely to be hit?

      Pull the number at her space. Black misses and stays out. Your colour is 1 damage each. The rest stay in the bag.
    ],
  ),
  card(
    [the line across the board],
    [someone is about to go below it],
    [Too deep to be carried out],
    [
      Knocked out below this line, you score zero, whatever you hold.

      Above it, you still score if you have an Artifact.

      *Ask yourself:* how many Boots is it back to here?
    ],
  ),
  card(
    [the nearest Artifact],
    [someone could take it],
    [One, and only one],
    [
      Its number is its points, and you can't put it down. You may leave it and go deeper.

      Taking it moves the dragon up one. Higher up, she pulls more cubes.

      A Backpack lets you carry one more.
    ],
  ),
  card(
    [the lowest white cube on the Rage Track],
    [the dragon reaches it],
    [A Ghost is loose],
    [
      Put the white cube in the Clank area. It goes into the bag at the next attack.

      Pull a Ghost, and everyone still in the game takes 1 damage. Then it goes back to the Clank area for next time.
    ],
  ),
  card(
    [a Market room],
    [someone walks in],
    [Everything costs 7],
    [
      *Master Key:* opens locked tunnels, and 5 points \
      *Backpack:* one more Artifact, and 5 points \
      *Crown:* the points shown, best one first

      Buy as many as you can pay for. Gold you keep is 1 point each.
    ],
  ),
  card(
    [a Crystal Cave],
    [someone walks in],
    [Out of breath],
    [
      You can't spend any more Boots this turn. Everything else still works: buying cards, fighting, and teleporting.

      *Plan it:* this room is a stop, so get here on your last Boot.
    ],
  ),
  card(
    [the Monkey Shrine],
    [someone walks in],
    [Take an idol],
    [
      One each time you enter, 5 points. It isn't an Artifact, so it doesn't fill your hands or wake the dragon.

      Some cards pay you for having one.
    ],
  ),
  card(
    [the flag],
    [someone gets out, or is knocked out],
    [Now it's a race],
    [
      Home with an Artifact is 20 more points.

      From now on, on each turn they would have had, bag all the Clank and pull 4 cubes, or 6 with two players.

      They take no more damage. Everyone still inside does.
    ],
  ),
)

#grid(
  columns: (4.25in, 4.25in),
  rows: 2.75in,
  stroke: (thickness: 0.4pt, paint: luma(65%), dash: "dashed"),
  ..cards
)
