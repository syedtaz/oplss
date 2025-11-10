#import "@preview/ctheorems:1.1.3": *

#show: thmrules.with(qed-symbol: $square$)

#let definition = thmbox("definition", "Definition", inset: (x: 1.2em, top: 1em))

#let remark = thmbox("remark", "Remark", inset: (x: 1.2em, top: 1em))

#let theorem = thmbox("theorem", "Theorem", fill: rgb("#eeffee"))

#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node


#let cat = $cal(C)$

#set heading(numbering: "1.1.")

= Categories

#definition("Category")[
  A category $cal(C)$ consists of:
  1. A collection of objects $cal(C)_0$.

  2. For any given objects $X, Y in cal(C)_0$, a collection of morphisms from X to Y denoted by $cal(C)(X, Y)$ called a hom-set.

  3. For each object $X in cal(C)_0$, a morphism $"Id"_X in cal(C)(X, X)$ called the identity morphism.

  4. A binary operation $(compose)_(X,Y,Z): cal(C)(Y, Z) -> cal(C)(X, Y) -> cal(C)(X, Z)$ called the composition operator.

  This data should satisfy the following laws.

  1. Left Unit Law: For any morphism $f in cal(C)(X, Y)$

  $ f compose "Id"_X = f $

  2. Right Unit Law: For any morphism $f in cal(C)(X, Y)$

  $ "Id"_X compose f = f $

  3. Associative Law.
]

#definition("Isomorphism")[
  Given a category $cal(C)$, objects $a, b in cal(C)_0$ and a morphism $f : a -> b$
  in $cal(C)$, we say that $f$ is an isomorphism when there is a morphism
  $g : b -> a$ such that $f compose g = "Id"$ and $g compose f = "Id"$
]

#definition("Sections, Retractions")[
  A pair $(s, r)$ of morphisms $s : a -> b$ and $r : b -> a$ in $cal(C)$
  are called a section-retraction pair if $r compose s = "Id"_a$. $s$ is called the section and $r$ is called the retraction.
]

#definition("Monomorphism")[
  Let $f : a -> b$ be a morphism in $cal(C)$. We say that $f$ is a monomorphism
  if, for any two morphisms $g_1, g_2 : z -> a$, we have

  $ f compose g_1 = f compose g_2 => g_1 = g_2 $
]

= Universal Properties

#definition("Initial Object")[
  Let $cal(C)$ be a category. An object $A in cal(C)_0$ is initial if there is exactly one morphism *from* $A$ to any object $B in cal(C)_0$.
]


#definition("Terminal Object")[
  Let $cal(C)$ be a category. An object $A in cal(C)_0$ is terminal if there is exactly one morphism
  *to* $A$ from any object $B in cal(C)_0$.
]

#definition("Products")[
  Let $cat$ be a category and let $A, B in cat_0$ be
  objects of $cat$.

  A triple $(P, pi_l : P -> A, pi_r -> B)$ is called a product of $A$ and $B$ if
  for any triple $Q, q_i : Q -> A, q_i : Q -> B$ there is exactly one morphism
  $f: Q -> P$ such that the following diagram commutes.

  #set align(center)
  #diagram({
    let (Q, A, P, B) = ((0, 1), (1, 0), (1, 1), (1, 2))
    node(Q, $Q$)
    node(A, $A$)
    node(P, $P$)
    node(B, $B$)
    edge(Q, A, $q_1$, "->")
    edge(Q, B, $q_2$, "->")
    edge(Q, P, $f$, "-->")
    edge(P, A, $pi_l$, "->")
    edge(P, B, $pi_r$, "->")
  })
]

#definition("Coproducts")[
  Let $cat$ be a category and let $A, B in cat_0$ be
  objects of $cat$.

  The triple $(C, l_l : A -> C, l_r : B -> C)$ is called a coproduct of $A$ and
  $B$ if for any triple $(D, i_l : A -> D, i_r: B -> D)$ there exists exactly one
  morphism such that the following diagram commutes.

  #set align(center)
  #diagram({
    let (C, A, D, B) = ((0, 1), (1, 0), (1, 1), (1, 2))
    node(C, $C$)
    node(A, $A$)
    node(D, $D$)
    node(B, $B$)
    edge(A, C, $l_l$, "->")
    edge(B, C, $l_r$, "->")
    edge(C, D, $f$, "-->")
    edge(A, D, $i_l$, "->")
    edge(B, D, $i_r$, "->")
  })
]

= Functors

#definition("Functors")[
  Let $cal(C)$ and $cal(D)$ be categories. The functor $F$ from $cal(C)$ to
  $cal(D)$ consists of the following data:

  - A function $cal(C)_0 -> cal(D)_0$ written as $X |-> F(X)$.

  - For each $X, Y in cal(C)_0$, a function
  $
    cal(C)(X, Y) -> cal(D)(F(X), F(Y))
  $
  written as $f |-> F(f)$

  This data should satisfy the following properties:

  - (*Preserves composition*) For each $f in cal(C)(X, Y)$ and $g in cal(C)(Y, Z)$, we have that $F(g compose f) = F g compose F f$
  - (*Preserves identity*) For each $X in cal(C)$, we have that $F("Id"_X) = "Id"_F(X)$.
]

#definition("Cat")[]

= Natural Transformations

#definition("Natural Transformation")[
  Let $F, G: C -> D$ be functors. A natural transformation $alpha$ from $F$ to $G$
  consists of the following data: For each $X in cal(C)_0$, a morphism $alpha_X in cal(D)(F(X), G(X))$.

  We call $alpha$ a natural isomorphism if for each $X in cal(C)_0$,
  we have that $alpha_X$ is an isomorphism in D.

  This data should satisfy the following naturality condition: For each
  $f in cal(C)(X, Y)$, the following diagram should commute.


  #set align(center)
  #diagram({
    let (fx, gx, fy, gy) = ((0, 0), (1, 0), (0, 1), (1, 1))
    node(fx, $F(X)$)
    node(gx, $G(X)$)
    node(fy, $F(Y)$)
    node(gy, $G(Y)$)
    edge(fx, gx, $alpha_X$, "->")
    edge(fy, gy, $alpha_Y$, "->")
    edge(fx, fy, $F(f)$, "->")
    edge(gx, gy, $G(f)$, "->")
  })


]

#definition("Identity Natural Transformation")[]

#definition("Vertical Composition")[]

#definition("Horizontal Composition")[]

#definition("Equivalent Categories")[]

= Adjunctions

#definition("Adjoint Pair")[]

= Monads and Effects

#definition("Kleisli Triple")[]

#definition("Monad")[]

= Inductive Datatypes & Initial Algebras

#definition("F-algebra")[]

= Fusion Property

= Terminal Coalgebras & Coinductive Datatypes
