#import "@preview/ctheorems:1.1.3": *
#show: thmrules.with(qed-symbol: $square$)

#let definition = thmbox("definition", "Definition", inset: (x: 1.2em, top: 1em))

#let exercise = thmbox("exercise", "Exercise", fill: rgb("#eeffee"))

#let claim = thmbox("claim", "Claim", fill: rgb("#ffe9ec"))

#let proof = thmproof("proof", "Proof")

#let answer = thmproof("answer", "Answer")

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

If $X$ is an antisymmetric preordered set, then $bold("Pre")(X, <=)$ does not have
any loops other than the identity morphism.

#proof[
  By definition, $x <= y and y <= x => x = y$. Therefore, $"hom"(x, y) = "hom"(x, x) = "Id"_X$.

  Let $x,y,z in X$ such that $x <= y, y <= z, z <= x$. By transitivity, $y <= x$
  and by antisymmetry $x = y = z$.
]

#exercise[Is $bold("Pos")$ a preorder category itself?]

#exercise[Show that if $f : a -> b$ is an isomorphism with inverse
  $g: b -> a$, then $g$ is an isomorphism with inverse $f$.]

#proof[
  Assume that $f : a -> b$ is an isomorphism with inverse $g : b -> a$. Therefore,
  $f compose g = "Id"$ and $g compose f = "Id"$. This is the definition of
  an isomorphism for $g$ with inverse $f$.
]

#exercise[
  Show that a morphism $f : a -> b in cal(C)$ is an isomorphism in at most one way,
  that is, show that its inverse is unique if it exists.
]

#proof[
  Given a morphism $f : a -> b in cal(C)$, assume that it is isomorphic. Therefore,
  there exists a morphism $g : b -> a in cal(C)$ such that $f compose g = "Id"$ and $g compose f = "Id"$.

  Assume for the sake of contradiction that $g$ is not unique. Therefore, there exists a morphism $g'$ such that $f compose g' = "Id"$ and $g' compose f = "Id"$ and $g != g'$. Then, by associativity,

  $
    (g' compose f) compose g & = "Id" compose g = g \
    g' compose (f compose g) & = g' compose "Id" = g'
  $

  However, we know that $g != g'$. Therefore, $g$ must be unique if it exists.
]

#exercise[
  Show that the composition of two isomorphisms is an isomorphism.
]

#proof[
  Let $cal(C)$ be an arbitrary category and let $f : a -> b in cal(C)(a, b)$ be an
  isomorphism with inverse $g$. Similarly, let $f' : b -> c in cal(C)(b, c)$ be an
  isomorphism with inverse $g'$. Note that,

  $
    f compose f' compose g' compose g = f compose "Id" compose g = f compose g = "Id" \
    g' compose g compose f compose f' = g' compose "Id" compose f' = g' compose f' = "Id"
  $

  Therefore, $f compose f'$ is an isomorphism with inverse $g' compose g$.
]

#exercise[
  Show that any identity morphism is an isomorphism.
]

#proof[
  Let $cal(C)$ be an arbitrary category. Let $a in cal(C)_0$ be an arbitrary object with an identity morphism $"Id"_a$. Note that $"Id"_a compose "Id"_a = "Id"_a$
  and thus $"Id"_a$ is isomorphic with inverse $"Id"_a$. Since $a, cal(C)$ and $"Id"_a$ were arbitrary, this holds for all identity morphisms.
]

#exercise[
  Consider the following Haskell datatype. Construct two diﬀerent isomorphisms between BW and the type Bool of booleans.
  ```haskell
  data BW = Black | White
  ```
]

#answer[
  Observe that $"iso1" compose "inv1" = "Id"_("Bool")$ and $"inv1" compose "iso1" = "Id"_("BW")$ and analagously for iso2 and inv2.
  #grid(
    columns: 2,
    gutter: 20pt,
    align: center,
    grid.cell(```haskell
    iso1 :: BW -> Bool
    iso1 Black = False
    iso1 White = True

    inv1 :: Bool -> BW
    inv1 False = Black
    inv1 True = White
    ```),
    grid.cell(```haskell
    iso2 :: BW -> Bool
    iso2 Black = True
    iso2 White = False

    inv2 :: Bool -> BW
    inv2 False = White
    inv2 True = Black
    ```),
  )

]

#exercise[
  Characterize the isomorphisms in *Set*.
]

#claim[Isomorphisms in *Set* are bijections.]

#proof[
  Let $A, B in bold("Set")_0$ be two arbitrary sets and let $f : bold("Set")(A, B)$ be an isomorphic morphism. Therefore, there exists $g : bold("Set")(B, A)$ such that

  $
    f compose g = "Id"_B "and" g compose f = "Id"_A
  $

  Let $a in A, b in B$ be arbitrary elements such that $f(a) = b$. Note that

  $
    a = "Id"_A (a) = (g compose f)(a) = g(f(a)) = g(b)
  $

  This proves that $forall a in A, b in B : f(a) = b => a = g(b)$. Now, let's assume that $g(b) = a$.

  $
    b = "Id"_B (b) = (f compose g)(b) = f(g(b)) = f(a)
  $

  Therefore, $forall a in A, b in B : a = g(b) => f(a) = b$. Since $f$ was an arbitrary isomorphism, this proves that isomorphisms in *Set* are bijections.
]
