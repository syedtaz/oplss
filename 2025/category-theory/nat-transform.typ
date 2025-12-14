#set text(
  font: "Gentium Plus",
)
#import "@preview/ctheorems:1.1.3": *
#import "@preview/note-me:0.5.0": *
#show: thmrules.with(qed-symbol: $square$)
#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#let definition = thmbox("definition", "Definition", inset: (x: 1.2em, top: 1em))

#let exercise = thmbox("exercise", "Exercise", fill: rgb("#eeffee"))

#let claim = thmbox("claim", "Claim", fill: rgb("#ffe9ec"))
#let lemma = thmbox("claim", "Lemma", fill: rgb("#ffe9ec"))

#let proof = thmproof("proof", "Proof")

#let answer = thmproof("answer", "Answer")

#let ss = $bold("Set")$
#let mb = $bold("Maybe")$
#let cat = $cal(C)$
#let pos = $bold("Pos")$
#let monoid = $bold("Monoid")$
#let list = $bold("List")$
#let id = "Id"
#let ob = "ob"

= Natural Transformations

#definition[
  Let $F : cat -> cal(D)$ be a functor. The identity
  natural transformation is given by the following data

  $
    forall X in ob cat : (id_F)_X := id_(F(X))
  $

]

#exercise[
  Show that the identity natural transformation satisfies
  the properties of natural transformations.
]

#proof[
  Let $cat$ be an arbitrary category and $F : cat -> cal(D)$ be a functor. Let $X, Y in ob cat$ and let $f in cat (X, Y)$. Consider the following diagram.

  #set align(center)
  #diagram({
    let (x1, y1) = ((0, 0), (0, 2))
    node(x1, $X$)
    node(y1, $Y$)
    edge(x1, y1, $f$, "->")

    let (x2, y2) = ((2, 2), (2, 4))
    node(x2, $F(X)$)
    node(y2, $F(Y)$)
    edge(x2, y2, $F f$, "->")
    edge(x1, x2, $F$, "->")
    edge(y1, y2, $F$, "->")

    let (x3, y3) = ((4, 2), (4, 4))
    node(x3, $F(X)$)
    node(y3, $F(Y)$)
    edge(x1, x3, $F$, "-->")
    edge(y1, y3, $F$, "-->")
    edge(x3, y3, $F f$, "->")
    edge(x2, x3, $id_F(X)$, "->")
    edge(y2, y3, $id_F(Y)$, "->")
  })
  #set align(left)

  The identity natural transformation $iota : F => F$
  is determined by $id_F$. Note that,
  $
    F f compose id_(F(X)) = id_(F(Y)) compose F f
  $
  which satisfies the naturality conditions.
]

#definition[
  Let $F, G, H : cat -> cal(D)$ be functors and let
  $alpha : F => G, beta : G => H$ be natural transformations.

  The vertical composition of $alpha$ and $beta$
  is the natural transformation $dot alpha B$ given
  by the following data.

  $
    forall X in ob cat : (beta compose alpha)X := beta_X compose alpha_X
  $
]

#exercise[
  Show that for any functors $F, G, H : cat -> cal(D)$
  and $alpha : F => G, beta : G => H$ natural transformations,
  the vertical composition of $F$ and $G$ satisfy the
  properties of a natural transformation.
]

#proof[
  Let $X, Y in ob cat$ and $f in cat (X, Y)$. Let $F, G, H$
  be arbitrary functors from $cat -> cal(D)$ and $alpha$ and $beta$ be the appropriate natural transformations.

  #set align(center)
  #diagram({
    let (x0, y0) = ((0, 0), (0, 1))
    let (x02, x03) = ((2, 0), (4, 0))
    let (y02, y03) = ((2, 1), (4, 1))
    node(x02, $X$)
    node(x03, $X$)
    node(y02, $Y$)
    node(y03, $Y$)
    edge(x0, x02, "-->")
    edge(x02, x03, "-->")
    node(x0, $X$)
    node(y0, $Y$)
    edge(y0, y02, "-->")
    edge(y02, y03, "-->")
    edge(x0, y0, $f$, "->")
    edge(x02, y02, "-->")
    edge(x03, y03, "-->")

    let (x1, y1) = ((2, 2), (2, 4))
    node(x1, $F(X)$)
    node(y1, $F(Y)$)
    edge(x1, y1, $F f$, "->")

    let (x2, y2) = ((4, 2), (4, 4))
    node(x2, $G(X)$)
    node(y2, $G(Y)$)
    edge(x2, y2, $G g$, "->")

    edge(x1, x2, $alpha_X$, "->")
    edge(y1, y2, $alpha_Y$, "->")

    let (x3, y3) = ((6, 2), (6, 4))
    node(x3, $H(G(X))$)
    node(y3, $H(G(Y))$)
    edge(x3, y3, $H G g$, "->")

    edge(x2, x3, $beta_X$, "->")
    edge(y2, y3, $beta_Y$, "->")

    edge(x0, x1, $F$, "-->")
    edge(y0, y1, $F$, "-->")

    edge(x02, x2, $G$, "-->")
    edge(y02, y2, $G$, "-->")

    edge(x03, x3, $H$, "-->")
    edge(y03, y3, $H$, "-->")
  })
  #set align(left)

  Note that $beta compose a : F => H$ is a natural transformation from $cat -> cal(D)$ since

  $
    H G g compose (beta_X compose alpha_X) = (beta_Y compose alpha_Y) compose F f
  $
]


#definition[
  Let $cal(C), cal(D)$ be categories. The category of
  functors from $cal(C) -> cal(D)$ is given by the
  following data:

  - An object is a functor $F : cat -> cal(D)$.
  - A morphism from $F$ to $G$ is a natural transformation $alpha : F => G$.
  - The identity morphism on $F$ is given by the identity natural transformation $id_F$.
  - The composition of $F$ and $G$ is given by the composition $beta compose alpha$.
]

#exercise[
  Show that for any two categories $cat$ and $cal(D)$, the functor category from $cat$ to $cal(D)$ satisfies the properties of a category.
]

#proof[
  Let $cat, cal(D)$ be arbitrary categories and let $cal(F)$ be the category of functors from $cal(C) -> cal(D)$.

  Let $alpha_F : F => G in cal(F)(F, G)$ be an arbitrary morphism. Note that,

  $
    alpha_F compose id_F = alpha quad "and" quad id_F compose alpha_F = alpha_F
  $

  Let $alpha : F => G in cal(F)(F, G), beta : G => H in cal(F)(G, H)$ and $gamma : H => I in cal(F)(H, I)$ be arbitrary morphisms. Consider the following diagram.

  #set align(center)
  #diagram({
    let (y1, y2, y3, y4) = ((0, 0), (1, 0), (2, 0), (3, 0))
    node(y1, $F$)
    node(y2, $G$)
    node(y3, $H$)
    node(y4, $I$)

    edge(y1, y2, $alpha$, "->")
    edge(y2, y3, $beta$, "->")
    edge(y3, y4, $gamma$, "->")
  })
  #set align(left)

  Note that,

  $
    gamma compose (beta compose alpha) = (gamma compose beta) compose alpha
  $
]

#exercise[
  Let $(X, <= )$ and $(Y, lt.eq')$ be posets. A functor between posets corresponds with an order-preserving function. Characterize the natural transformations between order-preserving functions.
]

#answer[
  Let $F, G: X -> Y$ be a functors. The natural transformation $alpha : F => G$ corresponds
  to an order preserving function between the posets
  determined by F and G.

  #set align(center)
  #diagram({
    let (x1, y1) = ((0, 0), (0, 2))
    node(x1, $x$)
    node(y1, $y$)
    edge(x1, y1, $<=$, "->")

    let (x2, y2) = ((2, 2), (2, 4))
    node(x2, $F(x)$)
    node(y2, $F(y)$)
    edge(x2, y2, $<='$, "->")
    edge(x1, x2, $F$, "->")
    edge(y1, y2, $F$, "->")

    let (x3, y3) = ((4, 2), (4, 4))
    node(x3, $G(x)$)
    node(y3, $G(y)$)
    edge(x1, x3, $G$, "-->")
    edge(y1, y3, $G$, "-->")
    edge(x3, y3, $<='$, "->")
    edge(x2, x3, $alpha_x$, "->")
    edge(y2, y3, $alpha_y$, "->")
  })
]


// Natural Transformation
//   a : (F : C -> D) => (G : C -> D)
//   forall X \in obj(C), a_X : F(X) -> G(X)

// Have:
//   F1, G1 : C -> D
//   F2, G2 : D -> E
//   a : F1 => G1
//   b : F2 => G2

// To Obtain:
//   \forall X \in obj(C), (b o a)_X : F2(F1(X)) -> G2(G1(X))

// Have:
//   \forall X \in obj(C), a_X : F1(X) -> G1(X)                              // nat trans a
//   \forall Y \in obj(D), b_Y : F2(Y) -> G2(Y)                              // nat trans b
//   \forall X \in obj(C), b_(F1(X)) : F2(F1(X)) -> G2(F1(X))                // by instantiating b at F1(X)
//   \forall X \in obj(C), G2(a_X) : G2(F1(X)) -> G2(G1(X))                  // by applying functor G2 to a_X
//   \forall X \in obj(C), (G2(a_X) o b_a_(F1(X))) : F2(F1(X)) -> G2(G1(X))  // by composing the two morphisms above
