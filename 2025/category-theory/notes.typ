#import "@preview/ctheorems:1.1.3": *
#show: thmrules.with(qed-symbol: $square$)

#let definition = thmbox("definition", "Definition", inset: (x: 1.2em, top: 1em))

#let theorem = thmbox("theorem", "Theorem", fill: rgb("#eeffee"))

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
