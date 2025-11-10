#import "@preview/ctheorems:1.1.3": *
#import "@preview/note-me:0.5.0": *
#show: thmrules.with(qed-symbol: $square$)

#let definition = thmbox("definition", "Definition", inset: (x: 1.2em, top: 1em))

#let exercise = thmbox("exercise", "Exercise", fill: rgb("#eeffee"))

#let claim = thmbox("claim", "Claim", fill: rgb("#ffe9ec"))

#let proof = thmproof("proof", "Proof")

#let answer = thmproof("answer", "Answer")

#set heading(numbering: "1.1.")

= Categories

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

#exercise[
  Construct two diﬀerent section-retraction pairs between
  the type Bool of booleans and the type Int of integers in Haskell.
]

#answer[
  Consider the following functions.

  ```haskell
  section :: Bool -> Int
  section True = 0
  section False = 1

  retraction :: Int -> Bool
  retraction = (==) 0
  ```

  Note that,

  $
    ("retraction" compose "section") "True" & = "retraction"("section"("True")) \
                                            & = "retraction"(0) \
                                            & = "True" \
                                            & = "Id"_("Bool")
  $

  $
    ("retraction" compose "section") "False" & = "retraction"("section"("False")) \
                                             & = "retraction"(1) \
                                             & = "False" \
                                             & = "Id"_("Bool")
  $

  We can create another section-retraction pair by swapping 0 for any
  other integer.
]

#exercise[
  Show that the type Maybe a is a retract of the type [a].
]

#proof[
  Consider the following functions.

  ```haskell
  section :: [a] -> Maybe a
  section [] = Nothing
  section (x:_) = Just x

  retraction :: Maybe a -> [a]
  retraction Nothing = []
  retraction Just x = [x]
  ```

  Note that,

  $
    ("retraction" compose "section") [] & = "retraction"("section"([])) \
                                        & = "retraction"("Nothing") \
                                        & = [] \
                                        & = "Id"_([a])
  $

  $
    ("retraction" compose "section") [x] & = "retraction"("section"([x])) \
                                         & = "retraction"("Just" x) \
                                         & = [x] \
                                         & = "Id"_([a])
  $
]

#exercise[
  In the category of sets, show that a morphism $f : X -> Y$ is a monomorphism if and only if it is injective.
]

#proof[
  *$f : X -> Y$ is a monomorphism $=>$ $f$ is injective.*

  Assume that $f$ is a monomorphism. Let $x_1, x_2 in X$ be arbitrary elements
  such that $f(x_1) = f(x_2)$. Let $g_1, g_2 : bb(1) -> X$ be the following morphisms where $bb(1)$ is the singleton set ${{}}$.

  $
    g_1 : bb(1) -> X : { {} } -> x_1 \
    g_2 : bb(1) -> X : { {} } -> x_2
  $

  Since $f$ is monomorphic,

  $
    (f compose g_1)({{}}) & = (f compose g_2)({{}}) \
          => f(g_1({{}})) & = f(g_2({{}})) \
             => g_1({{}}) & = g_2({{}}) \
                   => x_1 & = x_2
  $

  *$f$ is injective $=>$ $f : X -> Y$ is a monomorphism.*

  Assume that $f$ is injective. Let $g_1, g_2 : Z -> X$  be arbitrary morphisms  such that $f compose g_1 = f compose g_2$. Let $z in Z$ be an arbitrary element. Therefore, by the definition of an injective function,

  $
    (f compose g_1)(z) & = (f compose g_2)(z)
                         => f(g_1(z)) & = f(g_2(z))
                                        => g_1(z) & = g_2(z)
  $

  Since $g_1, g_2$ have the same domain, codomain and $z$ was an arbitrary element, the axiom of functional extensionality implies that $g_1 = g_2$. Therefore, $f$ is a monomorphism.

]


= Universal Properties

#exercise[
  Does the category $dot$ have an initial object?
]

#answer[
  No. There are no objects in $dot$.
]

#exercise[
  Does the following category $cal(C)$ have an initial object?
  $
    A quad B
  $
]

#answer[
  No. There is no morphism in $cal(C)(A, B)$.
]

#exercise[
  Does the following category $cal(C)$ have an initial object?
  $
    A -> B
  $
]

#answer[
  Yes. The identity morphism maps $A$ to $A$ and there is exactly
  one morphism in $cal(C)(A, B)$. Therefore, $A$ is the initial object.
]

#exercise[
  Does the following category $cal(C)$ have an initial object?
  $
    A <-> B
  $
]

#answer[
  Yes. Both $A$ and $B$ are initial objects. The identity morphisms
  map $A$ and $B$ to themselves and there is a unique morphism from $A$ to $B$ and from $B$ to $A$.
]

#exercise[
  Does the following category $cal(C)$ have an initial object?
  $
    A arrows.rr B
  $
]

#answer[
  No. There are two morphisms from $A$ to $B$ and no morphism from
  $B$ to $A$.
]

#exercise[
  Identify an initial object in the category *Set*. Prove that it is an initial object.
]

#proof[
  The empty set $emptyset$ is the inital object in the category *Set*. For any set $x in bold("Set")$, the number of functions from $emptyset$ to $x = |x|^(|emptyset|) = |x|^0 = 1$. Therefore, there is exactly single one from the empty set to any other set.
]

#exercise[
  Identify an initial object in the category $cal(L)$ of Lean types. Prove
  that it is indeed initial.
]

#proof[
  The empty type Empty is the initial object. Empty.Elim is a function from $e$ to any type $t in cal(L)_0$. Therefore, the following function

  $
    "fromFalse" : "Empty" -> t = lambda x : "Empty" . "Empty.Elim" x
  $

  is the morphism from Empty to any object in $cal(L)_0$.

]

#todo[
  Ask Anton. Not sure how to prove this.
]

#exercise[
  Let $A$ and $A'$ be initial objects in $cal(C)$. Construct an isomorphism $i : A ~ A'$.
]

#proof[
  Let $A$ and $A'$ be a initial objects in an arbitrary category $cal(C)$.
  Therefore, there exists a morphism $f: A -> A'$ and a morphism $g: A' -> A$.
  Note that,

  $
    f compose g = "Id"_(A') "and" g compose f = "Id"_A
  $

  Therefore, $f$ is an isomorphism on $A$ and A' with inverse $g$.
]

#exercise[
  Let $A$ be an initial object in $cal(C)$, and let $A'$ be isomorphic to $A$ (via an isomorphism $i: A ~ A'$). Show that $A'$ is an initial object of $cal(C)$.
]

#proof[
  Assume that $A$ is an initial object in $cal(C)$ and let $A'$ be isomorphic
  to $A$. Therefore, there exists a morphism $f : A' -> A$.

  Let $B in cal(C)_0$ be an arbitrary element. Since $A$ is an initial object, there exists a morphism $g : A -> B$. Therefore,

  $
    (g compose f)(A') & = g(f(A')) = g(A) = B
  $

  Since $B$ was an arbitrary element, there is a morphism from $A'$ to
  all objects in $cal(C)$.

  Assume for the sake of contradiction that this morphism is not unique. Therefore

]

#exercise[
  Let $(X,<=)$ be a poset. Describe what an initial object looks like in *Pos*$(X,<=)$.
]

#proof[
  The initial object is the minimal element.

  Let $x in X$ be a minimal element and let $y in X$ be an arbitrary element.
  Since $x$ is minimal, $x <= y$ and thus there is a morphism from $x$ to $y$.
  Since a poset is a preorder, this morphism is unique.
]

#exercise[
  Construct a category that does not have an initial object.
]

#proof[
  The category *Pos*$(bb(Z), <=)$ does not have an initial object.

  Let $x in bold("Pos")(Z, <=)_0$ be an initial object. Then $x - 1 in bold("Pos")(Z, <=)_0$ and there is a morphism from $x-1$ to $x$ but not the other way around. Therefore, $x$ cannot be an initial object.
]

== Products

#exercise[
  Does the category $dot$ have products?
]

#answer[
  No. There are no objects in $dot$.
]

#exercise[
  Does the category $A -> B$ have products?
]

#answer[
  No.
]

#exercise[
  Does the category $A arrows.lr B$ have products?
]

#answer[
  No.
]

#exercise[
  Does the category $A arrows.rr B$ have products?
]

#answer[
  No.
]

#exercise[
  Identify a product of sets $X$ and $Y$ in the category Set of sets. Prove that it is indeed a product.
]

#proof[
  The product in Set is the cartesian product $X times Y$.
]

#exercise[
  Identify a product of types A and B in the category
  $cal(L)$ of Lean types. Prove that it is indeed a product.
]

#proof[

]

#exercise[
  Let $(X,<=)$ be a poset. Describe what a product looks like in *Pos*$(X,<=)$.
]

#proof[

]

#exercise[
  Given two products of $A$ and $B$ in a category $cal(C)$, construct an isomorphism between them, that is, between their underlying objects.
]

#proof[

]

== Coproducts
