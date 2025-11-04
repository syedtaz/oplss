#import "@preview/ctheorems:1.1.3": *
#show: thmrules.with(qed-symbol: $square$)

#let definition = thmbox("definition", "Definition", inset: (x: 1.2em, top: 1em))

#let exercise = thmbox("exercise", "Exercise", fill: rgb("#eeffee"))

#let proof = thmproof("proof", "Proof")

#set heading(numbering: "1.1.")

= Exercises

#exercise[
  Prove that the following is a category.

  - An object is a Lean type of some fixed universe.

  - If $X$ and $Y$ are Lean types, then $frak(L)(X, Y)$ is the function type $X -> Y$.

  - The identity morphism $"Id"_X$ is the identity function $lambda x.x$.

  - The composition of functions is given by the composition of functions.

  $ f compose g = lambda x. g f x $
]

#proof[
  Assume the axiom of functional extensionality i.e given some arbitrary types $A, B$ and functions $f, g : A -> B$

  $ forall x : A, f x = g x <=> f = g $

  Let $f in frak(L)(X, Y)$ be an arbitrary morphism and $a : X$ be an arbitrary object. Therefore,

  $
    (f compose "Id"_X)(a) & = (f compose lambda x. x)(a) \
                          & = (lambda y. (lambda x. x)(f y))(a) \
                          & = (lambda y. f y)(a) \
                          & = f a
  $

  By the axiom of functional extensionality, $f compose "Id"_X = f$. Similarly,

  $
    ("Id"_X compose f)(a) & = (lambda x. x compose f)(a) \
                          & = (lambda y. f ((lambda x. x) y)) (a) \
                          & = (lambda y. f y)(a) \
                          & = f a
  $

  By the axiom of functional extensionality, $"Id"_X compose f = f$.

  Consider three arbitrary morphisms $f in frak(L)(X, Y), g in frak(L)(Y, Z), h in frak(L)(Z, X)$. Let $a : X$ be an arbitrary object. Therefore,

  $
    (h compose (g compose f))(a) & = (h compose lambda x.f g x)(a) \
                                 & = ((lambda y. (lambda x. f g x))(h y))(a) \
                                 & = (lambda x. f g x)(h a) \
                                 & = f g h a
  $

  Similarly,
  $
    ((h compose g) compose f)(a) & = ((lambda x. g h x) compose f)(a) \
                                 & = (lambda y . f (lambda x. g h x)(y))(a) \
                                 & = f (lambda x. g h x)(a) \
                                 & = f g h a
  $

  By the axiom of functional extensionality, $h compose (g compose f) = (h compose g) compose f$.
]

#exercise[
  A partially ordered set is a preordered set $(X, <=)$ satisfying the following additional axiom (antisymmetry). What does this axiom say about $bold("Pre")(X, <=)$?

  $ forall x, y in X: (x <= y and y <= x) => x = y $
]

If X is an antisymmetric preordered set, then $bold("Pre")(X, <=)$ does not have
any loops other than the identity morphism.

#proof[
  By definition, $x <= y and y <= x => x = y$. Therefore, $"hom"(x, y) = "hom"(x, x) = "Id"_X$.

  Let $x,y,z in X$ such that $x <= y, y <= z, z <= x$. By transitivity, $y <= x$
  and by antisymmetry $x = y = z$.
]

#exercise[Is $bold("Pos")$ a preorder category itself?]
