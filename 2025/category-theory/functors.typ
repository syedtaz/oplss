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

= Functors

#lemma[
  In a given category $cat$ which has products/coproducts, given two maps
  $f: X -> X'$ and $g : Y -> Y'$ it is possible to construct maps

  $
            f + g : X + Y & -> X' + Y' \
    f times g : X times Y & -> X' times Y'
  $
]

#proof[
  If $cat$ has products then it has projections $pi_X : X times Y -> X$
  and $pi_Y : X times Y -> Y$. Therefore, $f compose pi_X : X times Y -> X'$
  and $g compose pi_Y : X times Y -> Y'$. By the universal property of products,
  there exists a map from $X times Y -> X' times Y'$.

  Similarly, since $cat$ has coproducts there are morphisms $Pi_X' : X' -> X' + Y'$ and $Pi_Y' : Y' -> X' + Y'$. Therefore, $Pi_X' compose f : X -> X' + Y'$
  and $Pi_Y' compose g : Y -> X' + Y'$. By the universal property of coproducts, there exists a map from $X + Y -> X' + Y'$.
]

#exercise[
  Functors preserve isomorphism. For any functor $F : cat -> cal(D)$
  and isomorphisms $f : X tilde.equiv Y$ in $cat$, $F X -> F Y$ is also an isomorphism.

  $
    F f : F X -> F Y \
    F f^(-1) : F Y -> F X
  $
]


#proof[
  Note that $f in cat(X, Y)$ and $id_Y in cat(Y, Y)$. Since $F$ is a functor
  it preserves composition and identity. Therefore,

  $
    F(f compose f^(-1)) & = F(f) compose F(f^(-1)) \
             => F(id_X) & = F(f) compose F(f^(-1)) \
            => id_(F X) & = F(f) compose F(f^(-1))
  $

  Similarly,

  $
    F(f^(-1) compose f) & = F(f^(-1)) compose F(f) \
             => F(id_Y) & = F(f^(-1)) compose F(f) \
            => id_(F Y) & = F(f^(-1)) compose F(f)
  $

  Therefore, $F f : F X -> F Y$ is an isomorphism with inverse $F f^(-1)$.
]
#definition[
  The $list$ functor is a functor from $ss$ to $ss$ defined by the following data:

  - The function on objects is given by

  $
    "ob" ss -> "ob" ss : X |-> list(X)
  $

  - For each $X, Y in ss$ the function on morphisms given by

  $
    ss(X, Y) -> ss(list(X), list(Y)) : f |-> list(f)
  $

  where $list(f) : list(X) -> list(Y) = [x_1, dots, x_n] -> [f(x_1), dots, f(x_n)]$
]

#exercise[Show that $list$ is a functor, that is, show that it preserves identity and composition of functions.]

#proof[
  Let $X in ss$ be an arbitrary set. Then,

  $
    list(id_X) & = [] = id_(F(X)) \
    list(id_X) & = [id_X (x)] = [x] = id_(F(X)) \
    list(id_X) & = [id_X (x_1), dots, id_X (x_n)] = [x_1, dots, x_n] = id_(F(X))
  $

  Therefore, $list$ preserves identity morphisms.

  Let $f in ss(X, Y)$ and $g in ss(Y, Z)$. Note that,

  $
                  list(g compose f)({}) & = [] = (list(g) compose list(f))({}) \
                 list(g compose f)({x}) & = [(g compose f)(x)] = list(g)([f x]) = (list(g) compose list(f))[x] \
    list(g compose f)({x_1, dots, x_n}) & = [(g compose f)(x_1), dots, (g compose f)(x_n)] \
                                        & =list(g)([f(x_1), dots, f(x_n)]) \
                                        & =(list(g) compose list(f))[x_1, dots, x_n]
  $

  Therefore, $list$ preserves composition.
]

#exercise[Consider the function $mb : ob ss -> ob ss$ sending a set $X$ to
  $X + {star}$. For any two sets $X$ and $Y$ and $f : X -> Y$, define a function

  $
    mb(f) : mb X -> mb Y
  $

  and show that this assignment satisfies the functor laws.
]

#answer[
  Let $X, Y in ss$ and let $f : X -> Y$. Let

  $
       mb(f)(x) & = f(x) \
    mb(f)(star) & = star
  $

  Note that,

  $
    mb(id)(x) = id x = id_(mb(x)) \
    mb(id)(star) = id star = id_(mb(x))
  $

  Therefore, $mb$ preserves identity. Now, let $f in mb X -> mb Y$ and
  let $g in mb Y -> mb Z$. Note that,

  $
    mb(g compose f)(x) & = (mb g) (f x) = (mb g compose mb f)(x)
  $
]

#exercise[
  Let $cat$ be a category with chosen products, and let $A in "ob" cat$. Construct
  a functor $(times A) : cat -> cat$ that, on objects, is given by

  $
    (times A) X := X times A
  $
]

#answer[
  Let $cat$ be a category with chosen product and let $A in ob cat$. Let
  $(times A)X := X times A$. If $f : cat(X, Y)$, then $(times A)(f) : cat -> cat$ is the
  following morphism determined by the universal property of products.

  #set align(center)
  #diagram({
    let (x, xpa, a1, y, ypa, a2) = ((0, 0), (5, 0), (10, 0), (0, 4), (5, 4), (10, 4))
    node(x, $X$)
    node(xpa, $X times A$)
    node(a1, $A$)
    node(y, $Y$)
    node(ypa, $Y times A$)
    node(a2, $A$)

    edge(xpa, x, $pi_(l(x,a))$, "->")
    edge(xpa, a1, $pi_(r(x,a))$, "->")
    edge(x, y, $f$, "->")
    edge(a1, a2, $id_a$, "->")
    edge(ypa, a2, $pi_(r(y, a))$, "->")
    edge(ypa, y, $pi_(l(y, a))$, "->")

    edge(xpa, y, $f compose pi_(l(x, a))$, "-->")
    edge(xpa, a2, $id_a compose pi_(r(x, a))$, "-->")


    edge(xpa, ypa, $(times A)(f)$, "-|>")
  })
  #set align(left)

  Let $X in ob cat$ and consider the following diagram.  Note that
  $(times A)(id_X) = id_((times A)X)$

  #set align(center)
  #diagram({
    let (x, xpa, a1, y, ypa, a2) = ((0, 0), (5, 0), (10, 0), (0, 4), (5, 4), (10, 4))
    node(x, $X$)
    node(xpa, $X times A$)
    node(a1, $A$)
    node(y, $X$)
    node(ypa, $X times A$)
    node(a2, $A$)

    edge(xpa, x, $pi_(l(x,a))$, "->")
    edge(xpa, a1, $pi_(r(x,a))$, "->")
    edge(x, y, $id_X$, "->")
    edge(a1, a2, $id_a$, "->")
    edge(ypa, a2, $pi_(r(y, a))$, "->")
    edge(ypa, y, $pi_(l(y, a))$, "->")

    edge(xpa, y, $id_X compose pi_(l(x, a))$, "-->")
    edge(xpa, a2, $id_a compose pi_(r(x, a))$, "-->")


    edge(xpa, ypa, $(times A)(id_X)$, "-|>", bend: -30deg)
    edge(xpa, ypa, $id_((times A)X)$, "--|>", bend: +30deg)
  })
  #set align(left)

  Let $f in cat(X, Y)$ and $g in cat(Y, Z)$. Consider the following diagram.

  #set align(center)
  #diagram({
    let (x, xpa, a1, y, ypa, a2, z, zpa, a3) = (
      (0, 0),
      (6, 0),
      (12, 0),
      (0, 5),
      (6, 5),
      (12, 5),
      (0, 10),
      (6, 10),
      (12, 10),
    )
    node(x, $X$)
    node(xpa, $X times A$)
    node(a1, $A$)

    node(y, $Y$)
    node(ypa, $Y times A$)
    node(a2, $A$)

    node(z, $Z$)
    node(zpa, $Z times A$)
    node(a3, $A$)

    edge(xpa, x, $pi_(l(x,a))$, "->")
    edge(xpa, a1, $pi_(r(x,a))$, "->")
    edge(x, y, $f$, "->")
    edge(a1, a2, $id_a$, "->")

    edge(zpa, z, $pi_(l(z,a))$, "->")
    edge(zpa, a3, $pi_(r(z,a))$, "->")
    edge(y, z, $g$, "->")
    edge(a2, a3, $id_A$, "->")


    edge(xpa, z, $g compose f compose pi_(l(x, a))$, "-->")
    edge(xpa, a3, $id_a compose id_a compose pi_(r(x, a))$, "-->")


    edge(xpa, ypa, $(times A)(f)$, "-|>")
    edge(ypa, zpa, $(times A)(g)$, "-|>")
    edge(xpa, zpa, $(times A)(g compose f)$, "-|>", bend: +20deg)
  })
  #set align(left)

  By the universal property of products, there exists a morphism
  from $X times A -> Z times A$ which we have defined as $(times A)(g compose f)$.
  We can see from the diagram that this is equal to $(times A)(g) compose (times A)(f)$.
]

#exercise[
  Let $A in "ob" ss$. Construct a functor $(times A): ss -> ss$ that, on objects,
  is given by

  $
    (times A)X := X times A
  $
]

#proof[
  Let $A in ob ss$. Let $(times A)X := X times A$. Let $f in (X, Y)$. Let
  $Z in ob (times A)X$. Then,

  $
    (times A)(f)(Z) = cases(
      f & "if" Z = X,
      g(x) = {A} & "if" Z = A,
    )
  $

]

#exercise[
  Let $cat$ be a category with chosen coproducts, and let $A in "ob" cat$. Construct a functor $(plus A) : cat -> cat$ that, on objects, is given by

  $
    (plus A) X := X plus A
  $
]

#answer[
  Let $cat$ be a category with chosen coproduct and let $A in ob cat$. Let
  $(+A)X := X + A$. If $f : cat(X, Y)$, then $(+A)(f) : cat -> cat$ is the
  following morphism determined by the universal property of coproducts.

  #set align(center)
  #diagram({
    let (x, xsa, a1, y, asy, a2) = ((0, 0), (5, 0), (10, 0), (0, 4), (5, 4), (10, 4))
    node(x, $X$)
    node(xsa, $X + A$)
    node(a1, $A$)
    node(y, $Y$)
    node(asy, $Y + A$)
    node(a2, $A$)

    edge(x, xsa, $Pi_(l(x,a))$, "->")
    edge(a1, xsa, $Pi_(r(x,a))$, "->")
    edge(x, y, $f$, "->")
    edge(a1, a2, $id_a$, "->")
    edge(a2, asy, $Pi_(r(y, a))$, "->")
    edge(y, asy, $Pi_(l(y, a))$, "->")
    edge(x, asy, $Pi_(l(y, a)) compose f$, "-->")
    edge(a1, asy, $Pi_(r(y, a)) compose id_a$, "-->")
    edge(xsa, asy, $(+A)(f)$, "-|>")
  })
  #set align(left)

  Let $X in ob cat$ and consider the following diagram. Note that $(+A)(id_X) = id_((+A)X)$.

  #set align(center)
  #diagram({
    let (x, xsa, a1, y, asy, a2) = ((0, 0), (6, 0), (12, 0), (0, 6), (6, 6), (12, 6))
    node(x, $X$)
    node(xsa, $X + A$)
    node(a1, $A$)
    node(y, $X$)
    node(asy, $X + A$)
    node(a2, $A$)

    edge(x, xsa, $Pi_(l(x,a))$, "->")
    edge(a1, xsa, $Pi_(r(x,a))$, "->")
    edge(x, y, $id_X$, "->")
    edge(a1, a2, $id_A$, "->")
    edge(a2, asy, $Pi_(r(y, a))$, "->")
    edge(y, asy, $Pi_(l(y, a))$, "->")
    edge(x, asy, $Pi_(l(y, a)) compose id_X$, "-->")
    edge(a1, asy, $Pi_(r(y, a)) compose id_A$, "-->")


    edge(xsa, asy, $(+A)(id_X)$, "-|>", bend: -30deg)
    edge(xsa, asy, $id_((+ A)X)$, "--|>", bend: +30deg)
  })
  #set align(left)

  Let $f in cat(X, Y)$ and $g in cat(Y, Z)$. Consider the following diagram.

  #set align(center)
  #diagram({
    let (x, xsa, a1, y, asy, a2, z, zsa, a3) = (
      (0, 0),
      (6, 0),
      (12, 0),
      (0, 5),
      (6, 5),
      (12, 5),
      (0, 10),
      (6, 10),
      (12, 10),
    )
    node(x, $X$)
    node(xsa, $X + A$)
    node(a1, $A$)

    node(y, $Y$)
    node(asy, $Y + A$)
    node(a2, $A$)

    node(z, $Z$)
    node(zsa, $Z + A$)
    node(a3, $A$)

    edge(x, xsa, $Pi_(l(x,a))$, "->")
    edge(a1, xsa, $Pi_(r(x,a))$, "->")
    edge(x, y, $f$, "->")
    edge(a1, a2, $id_a$, "->")

    edge(y, z, $g$, "->")
    edge(a2, a3, $id_A$, "->")

    edge(z, zsa, $Pi_(r(z, a))$, "->")
    edge(a3, zsa, $Pi_(l(z, a))$, "->")

    edge(x, zsa, $Pi_(r(z, a)) compose g compose f$, "-->", bend: -22deg)
    edge(a1, zsa, $Pi_(l(z, a)) compose id_A compose id_A$, "-->", bend: 22deg)

    edge(xsa, asy, $(+A)(f)$, "-|>")
    edge(asy, zsa, $(+ A)(g)$, "->")
    edge(xsa, zsa, $(+ A)(g compose f)$, "-|>", bend: +35deg)
  })
  #set align(left)

  By the universal property of coproducts, there exists a morphism
  from $X + A -> Z + A$ which we have defined as $(+ A)(g compose f)$.
  We can see from the diagram that this is equal to $(+ A)(g) compose (+ A)(f)$.
]


#exercise[
  Let $A in "ob" ss$. Construct a functor $(plus A): ss -> ss$ that, on objects,
  is given by

  $
    (plus A)X := X plus A
  $
]

#answer[
  Let $A in "ob" ss$ and let $(+A)X := X + A$. If $f in ss(X, Y)$, then

  $
    (+A)(f) = f(X) & "if" A subset X \
       (+A)(f) = A & "if" A subset.not X
  $

  Note that,

  $
    (+A)(id_X) & = cases(
                   X "if" A subset X,
                   A "if" A subset.not X
                 ) \
               & = id_((+A)X)
  $


  Let $f in ss(X, Y)$ and $g in ss(Y, Z)$. Then,

  $
       (+A)(g compose f) & = cases(
                             A "if" A subset.not Y and A subset.not X,
                             g(A) "if" A subset Y and A subset.not X,
                             g(f(X + A)) "if" A subset X
                           ) \
    => (+A)(g compose f) & =(+A)(g) compose (+A)(f)
  $
]



#exercise[
  Let $R in "ob" ss$ be a set. Construct a functor $(R ->) : ss -> ss$ that,
  on objects, is given by

  $
    (R ->)X := R -> X
  $
]

#exercise[
  Let $cat$ be a category and let $R in "ob" cat$. Construct a functor $cat(R, -): cat -> ss$ that, on objects, is given by

  $
    (cat(R, -))X := cat(R, X)
  $
]

#exercise[
  Let $(X, <=)$ and $(Y, <=)$ be posets. Can you characterize/describe the functors from $pos(X, <=)$ to $pos(Y, <=)$ ?
]

#proof[
  Functors from $pos(X, <=) -> pos(Y, <=)$ are order preserving maps. In a partially
  ordered set, a morphism exists between elements $x, y in X$ if $x <= y$. If a
  functor $F f$ did not preserve order, then $f(x) lt.eq.not f(y)$ which would
  not preserve composition of morphisms.

]

#definition[
  The identity functor on a category $cat$ is specified by the following data.

  - The function on objects is given by $ob cat -> ob cat : X |-> X$.

  - The function on morphisms is given by $cat(X, Y) -> cat (X, Y) : f -> f$ for all $X, Y in ob cat$.
]

#exercise[
  Show that the identity functor is a functor.
]

#proof[
  Given some arbitrary category $cat$ and the identity functor $F$ over $cat$, note that

  $
    F(id_X) = id_X = id_(F(X))
  $

  and for each $f in cal(C)(X, Y)$ and $g in cal(C)(Y, Z)$,
  note that

  $
    F (g compose f) & = g compose f = F(g) compose F(f)
  $
]

#definition[
  Let $cal(C), cal(D), cal(E)$ be categories and let $F : cal(C) -> cal(D),
  G: cal(D) -> cal(E)$ be functors. The composition functor $F dot G$ is defined
  by:

  - The function on objects $ob cat -> ob cal(E) : X |-> G(F(X))$
  - For each $X, Y in ob cat$, a function on morphisms $f |-> G(F(f))$
]

#exercise[
  Show that $F dot G$ is a functor.
]

#proof[
  Let $X in ob cat$. Note that $(F dot G) id_X = G(F(id_X)) = id_(G(F(X)))$.

  Let $a in cat(X, Y)$ and $b in cat(Y, Z)$. Note that,

  $
    (F dot G)(b compose a) & = G(F(b compose a)) \
                           & = G(F(b) compose F(a)) quad    & text("F is a functor") \
                           & = G(F(b)) compose G(F(a)) quad & text("G is a functor")
  $
]

#exercise[
  Show that the category of categories is a category.
]

#proof[
  Let $cal(C), cal(D)$ be arbitrary categories and let $F in bold("Cat")(cal(C), cal(D))$ be an arbitrary morphism. Note that,

  $
    id_D compose F = F quad "and" quad F compose id_C = F
  $

  Let $F in bold("Cat")(cal(C), cal(D)), G in bold("Cat")(cal(D), cal(E)), H in bold("Cat")(cal(E), cal(F))$. Let $C$ be a category. Note that,

  $
    (H compose (G compose F))(C) & = H(G(F(C))) \
                                 & = (H(G))(F(C)) \
                                 & =(H compose G)(F(C)) \
                                 & = ((H compose G) compose F)) C
  $
]
