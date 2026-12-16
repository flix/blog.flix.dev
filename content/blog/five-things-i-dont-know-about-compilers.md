+++
title = "Seven Things I Don't Know About Compilers"
description = "Open problems I have run into while working on the Flix compiler."
date = 2026-12-16
authors = ["Magnus Madsen"]

[taxonomies]
tags = ["compilers", "language-design", "flix"]
+++

As 2026 draws to a close, here are seven questions I have:

1. **Are block comments a mistake?**
   ([Troels Henriksen thinks so](https://futhark-lang.org/blog/2017-10-10-block-comments-are-a-bad-idea.html))

2. **How can I implement a stateful REPL?** I see two requirements in tension:
   (A) the REPL must hold let-bound values, including lambdas, and (B) the REPL
   should let the user change declarations, e.g. traits or effects, on the fly.
   But changing a declaration may make a held value invalid, e.g. if an enum
   loses a case. Much worse, a lambda that was previously control-pure, and
   compiled as such, may suddenly gain an effect, which invalidates the code we
   generated for it.

3. **How should I sort completions in autocomplete?** When a programmer types
   `def foo(s: S)`, which completions for `S` should come first: `String` (a
   type), `Set` (a type and its companion module), or `SemiGroup` (a trait and
   its companion module)? Today, Flix suggests `SemiGroup` first, which is
   almost never what one wants. Do I have to resort to frequency-based
   heuristics?

4. **How can I cache ASTs on disk?** Reading them back must be faster than
   re-running the frontend on the source code. But at the same time, the cached
   data should not be blindly trusted, since it could be corrupted or malicious.

5. **How can I ensure deterministic output?** In Flix, lambda lifting and
   monomorphization are parallel compiler phases that rely on `GenSym` to create
   globally fresh names. The scheduling of parallel work is dynamic: it depends
   on factors such as the number of cores and the estimated work of each task.
   Consequently, the same construct may receive a different name from one run to
   the next, so compiling the same program twice may produce different bytecode.

6. **How can I make the tail-recursion and termination checkers see through
   `|>`?** If the call `xs |> loop(f)` is in tail position, then the function
   could be tail recursive and terminating, but the checkers cannot identify it
   as such. The problem is not specific to `|>` (which could be special-cased),
   but arises whenever programmers define similar functions themselves, e.g.
   `<|`, `||>`, `<||`.

7. **How can I support reference identity as equality with correct effect
   tracking?** For example, can I have a set of structs identified by their
   reference? What does my `Eq` trait look like? What about its instances? Given
   that mutable memory is region scoped, are these instances no longer global?
