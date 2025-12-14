#set text(
  font: "Gentium Plus",
)
#import "@preview/ctheorems:1.1.3": *
#import "@preview/note-me:0.5.0": *
#show: thmrules.with(qed-symbol: $square$)

#let definition = thmbox("definition", "Definition", inset: (x: 1.2em, top: 1em))

#let exercise = thmbox("exercise", "Exercise", fill: rgb("#eeffee"))

#let claim = thmbox("claim", "Claim", fill: rgb("#ffe9ec"))

#let proof = thmproof("proof", "Proof")

#let answer = thmproof("answer", "Answer")

#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node


= Products


#exercise[
  Does the category $dot$ have products?
]

#answer[
  Vacously, yes.
]

#exercise[
  Does the category $A -> B$ have products?
]

#answer[
  Consider the following category $cal(C)$.
  #set align(center)
  #diagram({
    let (A, B) = ((0, 0), (1, 0))
    node(A, $A$)
    node(B, $B$)
    edge(A, B, $f$, "->")
  })
  #set align(left)

  Let the product $A times B = A$. There are only two objects in
  $cal(C)$ and only a single object $Q = A$ such that there
  exists morphisms $Q -> A$ and $Q -> B$.
  #set align(center)


  #diagram({
    let (Q, A, P, B) = ((2, 0), (0, 1), (2, 1), (4, 1))
    node(Q, $A$)
    node(A, $A$)
    node(P, $A$)
    node(B, $B$)

    edge(Q, A, $id_A$, "->")
    edge(Q, B, $f$, "->")
    edge(Q, B, $f$, "->")
    edge(P, A, $id_A$, "->")
    edge(P, B, $f$, "->")
    edge(Q, P, $h$, "-->")
  })

  #set align(left)

  The map $h$ is the identity map for $A$ and it is unique by
  definition.
]


#exercise[
  Does the category $A arrows.lr B$ have products?
]

#answer[
  Consider the following category $cal(C)$.
  #set align(center)
  #diagram({
    let (A, B) = ((0, 0), (1, 0))
    node(A, $A$)
    node(B, $B$)
    edge(A, B, $f$, "->", bend: +30deg)
    edge(B, A, $f^(-1)$, "->", bend: +30deg)
  })
  #set align(left)

  The product is the object itself.
  #set align(center)


  #diagram({
    let (Q, A, P, B) = ((2, 0), (0, 1), (2, 1), (4, 1))
    node(Q, $A$)
    node(A, $A$)
    node(P, $A$)
    node(B, $B$)

    edge(Q, A, $id_A$, "->")
    edge(Q, B, $f$, "->")
    edge(P, A, $id_A$, "->")
    edge(P, B, $f$, "->")
    edge(Q, P, $h$, "-->")
  })

  #diagram({
    let (Q, A, P, B) = ((2, 0), (0, 1), (2, 1), (4, 1))
    node(Q, $B$)
    node(A, $A$)
    node(P, $B$)
    node(B, $B$)

    edge(Q, A, $f^(-1)$, "->")
    edge(Q, B, $"id"_b$, "->")
    edge(P, A, $f^(-1)$, "->")
    edge(P, B, $"id"_b$, "->")
    edge(Q, P, $h$, "-->")
  })

  #set align(left)

  The map $h$ is the identity map and it is unique by
  definition.
]


#exercise[
  Does the category $A arrows.rr B$ have products?
]

#todo[
  FIX ME
]

#answer[
  Consider the following category $cal(C)$.
  #set align(center)
  #diagram({
    let (A, B) = ((0, 0), (1, 0))
    node(A, $A$)
    node(B, $B$)
    edge(A, B, $f$, "->", bend: +30deg)
    edge(A, B, $g$, "->", bend: -30deg)
  })
  #set align(left)

  The product is $A$. There are only two objects in
  $cal(C)$ and only a single object $Q = A$ such that there
  exists morphisms $Q -> A$ and $Q -> B$.
  #set align(center)

  #todo[
    Just cause the arrows work doesnt mean it actually commutes. Always verify commutation.
  ]

  #diagram({
    let (Q, A, P, B) = ((2, 0), (0, 1), (2, 1), (4, 1))
    node(Q, $A$)
    node(A, $A$)
    node(P, $A$)
    node(B, $B$)

    edge(Q, A, $id_A$, "->")
    edge(Q, B, $f$, "->")
    edge(P, A, $id_A$, "->")
    edge(P, B, $f$, "->")
    edge(Q, P, $h$, "-->")
  })

  #diagram({
    let (Q, A, P, B) = ((2, 0), (0, 1), (2, 1), (4, 1))
    node(Q, $A$)
    node(A, $A$)
    node(P, $A$)
    node(B, $B$)

    edge(Q, A, $id_A$, "->")
    edge(Q, B, $g$, "->")
    edge(P, A, $id_A$, "->")
    edge(P, B, $g$, "->")
    edge(Q, P, $h$, "-->")
  })

  #diagram({
    let (Q, A, P, B) = ((2, 0), (0, 1), (2, 1), (4, 1))
    node(Q, $A$)
    node(A, $B$)
    node(P, $B$)
    node(B, $B$)

    edge(Q, A, $f$, "->")
    edge(Q, B, $g$, "->")
    edge(P, A, $id_B$, "->")
    edge(P, B, $id_B$, "->")
    edge(Q, P, $f$, "-->", bend: +30deg)
    edge(Q, P, $g$, "-->", bend: -30deg)
  })


  #set align(left)

  The map $h$ is the identity map for $A$ and it is unique by
  definition.
]


#exercise[
  Identify a product of sets $X$ and $Y$ in the category Set of sets. Prove that it is indeed a product.
]

#proof[
  The product in *Set* is the cartesian product. Let $A, B in "obj" bold("Set")$ be arbitrary sets. Let $P = {(a,b) : a in A, b in B}$. Let

  $
    pi_l : P -> A : pi_l ((a, b)) & = a \
    pi_r : P -> B : pi_r ((a, b)) & = b
  $

  Let $Q in "obj" bold("Set")$ be an arbitrary set and let $q_l: Q -> A$
  and $q_r: Q -> B$. Then,

  $
    f : Q -> P : f(q) = (q_l (q), q_r (q))
  $

  Note that,

  $
    (pi_l compose f)(q) & = pi_l (q_l (q), q_r (q)) = q_l (q) \
    (pi_r compose f)(q) & = pi_r (q_l (q), q_r (q)) = q_r (q)
  $

  Therefore, the diagram commutes. Assume there is another morphism
  $f'$ that satisfies this property. Therefore, for all $q in Q$,

  $
    f'(q) & = (pi_l (f'(q)), pi_r (f'(q))) \
          & = (pi_l compose f'(q), pi_r compose f'(q)) \
          & = (q_l (q), q_r (q))
  $

  By the axiom of extensional equality, these two morphisms are the same. Therefore, $f$ must be unique.
]

#exercise[
  Identify a product of types A and B in the category
  $cal(L)$ of Lean types. Prove that it is indeed a product.
]

#proof[
  The tuple type is the product in $cal(L)$. Let $A, B in "obj" cal(L)$ be
  arbitrary types. Let $P = (A, B)$ be the product type. Let

  $
    pi_l : P -> A : pi_l ((A, B)) & = A \
    pi_r : P -> B : pi_r ((A, B)) & = B
  $

  Let $Q in "obj" cal(L)$ be an arbitrary type and let $q_l: Q -> A$
  and $q_r: Q -> B$. Then,

  $
    f : Q -> P : f(q) = (q_l (q), q_r (q))
  $

  Note that,

  $
    (pi_l compose f)(q) & = pi_l (q_l (q), q_r (q)) = q_l (q) \
    (pi_r compose f)(q) & = pi_r (q_l (q), q_r (q)) = q_r (q)
  $

  Therefore, the diagram commutes. Assume there is another morphism
  $f'$ that satisfies this property. Therefore, for all $q in Q$

  $
    f'(q) & = (pi_l (f'(q)), pi_r (f'(q)) \
          & = (pi_l compose f'(q), pi_r compose f'(q)) \
          & = (q_l (q), q_r (q))
  $

  By the axiom of functional extensionality, these two morphisms are the same. Therefore, $f$ must be unique.
]

#exercise[
  Let $(X,<=)$ be a poset. Describe what a product looks like in *Pos*$(X,<=)$.
]

#answer[
  The product in *Pos*$(X,<=)$ is the least upper bound.

  Consider two
  arbitrary objects $A, B in "obj" bold("Pos")(X, <=)$. An object $P_c$
  has morphisms $pi_l: P_c -> A$ and $pi_r : P_c -> B$ if $P_c <= A$ and
  $P_c <= B$. Let $P$ be the greatest element in ${P_c : P_c <= A and P_c <= B}$ (unique up to isomorphism).

  If $P$ exists, it is the product and for all $Q in "obj" bold("Pos")(X, <=)$ such that $Q <= A$ and $Q <= B$, $Q <= P$ and that is the morphism $f$.

  In *Pos*$(X,<=)$, all morphisms are unique if they exist and, by transitivity, commutative diagrams always hold. Therefore, if $P$ exists
  the product diagram commutes and the morphism $f$ is unique.
]

#exercise[
  Given two products of $A$ and $B$ in a category $cal(C)$, construct an isomorphism between them, that is, between their underlying objects.
]

#answer[
  #set align(center)

  #diagram({
    // Products
    let (A, B) = ((0, 3), (5, 3))
    node(A, $A$)
    node(B, $B$)

    // Projections
    let (X, Y) = ((1, 6), (4, 6))
    node(X, $X$)
    node(Y, $Y$)

    edge(A, X, $pi_l$, "->")
    edge(A, Y, $pi_r$, "->")

    edge(B, X, $Pi_l$, "->")
    edge(B, Y, $Pi_r$, "->")

    // Sources
    let (Q) = (2, 0)
    node(Q, $Q$)
    edge(Q, X, $q_l$, "->", bend: -90deg)
    edge(Q, Y, $q_r$, "->", bend: +90deg)
    edge(Q, A, $f$, "->")
    edge(Q, B, $g$, "->")

    // Isomorphism
    edge(A, B, $i$, "-->", bend: +20deg)
    edge(B, A, $i^(-1)$, "-->", bend: +20deg)
  })
]

#exercise[
  Given a product $(P, pi_l : P → A, pi_r : P → B)$ of $A$ and $B$ in $cal(C)$, and an object $P'$ that is isomorphic to $P$ via an isomorphism $i : P tilde.equiv P'$, construct a product with object $P'$ of $A$ and $B$.
]

#proof[
  Since $i : P tilde.equiv P'$, there exists unique morphisms

  $
    i: P -> P' "and" i^(-1) : P' -> P
  $

  Let $P'$ be a product with the following projection functions.

  $
    Pi_l : P' -> A & : pi_l compose i^(-1) \
    Pi_l : P' -> B & : pi_r compose i^(-1)
  $

  Consider an arbitrary $A, B in "obj" cal(C)$ and $Q$ such that $q_l : Q -> A$, $q_r : Q -> B$ and unique $f: Q -> P$. Let $g = i compose f$

  $
    Pi_l compose g & = Pi_l compose i compose f \
                   & = pi_l compose i^(-1) compose i compose f \
                   & = pi_l compose f \
                   & = q_l
  $

  and

  $
    Pi_r compose g & = Pi_r compose i compose f \
                   & = pi_r compose i^(-1) compose i compose f \
                   & = pi_r compose f \
                   & = q_r
  $

  Therefore, $g$ is the map from $Q$ to $P'$ that makes the product diagram commute.

  Assume that $g$ is not unique. Therefore, there exists a morphism
  $g' : Q -> P'$ such that $Pi_l compose g' = q_l$ and $Pi_r compose g' = q_r$.
]

#todo[
  Uniqueness. -> FIX THIS
]

#todo[
  Let's assume there is an $f$ and $g$ that go from $Q -> P'$.

  Note that

  $
    i^(-1) compose f : Q -> P \
    i^(-1) compose g : Q -> P
  $

  We have that to show that the diagrams commute
  for $i^(-1) compose f$.

  $$

  By the universal property of $P$, we get that $i^(-1) compose f$ is unique and it's the same as $i^(-1) compose g$.

  $
    i^(-1) compose f = i^(-1) compose g
    => i compose i^(-1) compose f = i compose i^(-1) compose g
    => f = g
  $
]

#exercise[
  Let $cal(C)$ be a category and $T in "obj" cal(C)$ a terminal object. For any object $A in "obj" cal(C)$, construct a product of $A$ and $T$.
]

#proof[
  Let $A, B in "obj" cal(C)$ be arbitrary objects with a morphism $f: B -> A$ and let $T in "obj" cal(C)$ be the terminal object. Since
  $T$ is the terminal object, let $a_t$ and $b_t$ the unique morphisms to the terminal object.

  We will define the product $A times T$ as $A$ with the
  following projections.

  $
    pi_l : A times T & -> A = "id"_A \
    pi_r : A times T & -> T = a_t \
  $

  Therefore, the unique map we want is $h : B & -> A = f$. Note that the following diagram commutes which proves
  the existence of the product.
  #set align(center)

  #diagram({
    let (Q, A, P, B) = ((2, 0), (0, 1), (2, 1), (4, 1))
    node(Q, $B$)
    node(A, $A$)
    node(P, $A$)
    node(B, $T$)

    edge(Q, A, $f$, "->")
    edge(Q, B, $b_t$, "->")
    edge(P, A, $id_A$, "->")
    edge(P, B, $a_t$, "->")
    edge(Q, P, $f$, "-->")
  })

  #set align(left)

  Assume for the sake of contradiction that $f$ is not unique. Therefore, there exists a morphism $g : B -> A$ such that $"id"_A compose g = f => g = f$.
]

#exercise[
  Let $cal(C)$ be a category with a choice of product $(A times B, pi_l, pi_r)$ for any two objects $A,B in "obj" cal(C)$. Given morphisms $f : A -> C$ and $g: B → D$ in $cal(C)$, construct a morphism

  $
    f times g: A times B → C times D
  $
]

#answer[
  #set align(center)
  #diagram({
    let (A, P, B) = ((0, 0), (2, 0), (4, 0))
    let (C, Q, D) = ((0, 1), (2, 1), (4, 1))

    node(A, $A$)
    node(B, $B$)
    node(P, $A times B$)

    node(C, $C$)
    node(D, $D$)
    node(Q, $C times D$)

    edge(P, A, $pi_l$, "->")
    edge(P, B, $pi_r$, "->")

    edge(Q, C, $Pi_l$, "->")
    edge(Q, D, $Pi_r$, "->")

    edge(A, C, $f$, "->")
    edge(P, C, $f compose pi_l$, "->")

    edge(B, D, $g$, "->")
    edge(P, D, $g compose pi_r$, "->")

    edge(P, Q, $h$, "-->")
  })

  #set align(left)

  $A times B$ has a map to $C = f compose pi_l$ and a
  map to $D = g compose pi_r$. By the universal property of products, there is a unique map from $A times B -> C times D = h$.
]


#exercise[
  Let $cal(C)$ be a category with a choice of product $(A times B, pi_l, pi_r)$ for any two objects $A,B in "obj" cal(C)$. For any $A,B in "obj" cal(C)$, construct an isomorphism

  $
    A times B tilde.equiv B times A
  $
]

#proof[]
