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

2. **How do I implement a stateful REPL?** I see at least three major
   challenges: (a) the REPL can change declarations (e.g. trait declarations or
   effect declarations) and (b) the REPL has to hold values, including lambdas.
   How can that be reconciled?

3. **How should I rank type and trait completions in autocomplete?** For
   example, when typing `def foo(s: S)`, what completion order should be used
   for `S`? Does `String` (type), `Set` (type and module), or `SemiGroup` (trait
   and module) come first? Do I have to resort to frequentist heuristics?

4. **How can I store ASTs/IRs on disk in a format that is quicker to read than
   rerunning the frontend on the source code?** In particular, under the
   assumption that the disk format could be corrupted or malicious?

5. **How can I ensure deterministic output?** Specifically, monomorphization and
   lambda lifting are parallel under dynamic scheduling (we cannot know how many
   threads there are) and rely on GenSym for fresh names. Hence, two runs may
   assign different unique names.

6. **How can I make the tail recursion and termination checkers see through
   `|>`?** For example, a call `xs |> loop(f)` could be tail recursive and
   terminating, but is not syntactically so. The problem is not specific to `|>`
   (which is library defined), but arises whenever programmers define similar
   functions themselves, e.g. `<|`, `||>`, `<||`, and so on.

7. **How can I support reference identity as equality with correct effect
   tracking?** For example, can I have a set of structs identified by their
   reference? What does my `Eq` trait look like? What about its instances? Given
   that mutable memory is region scoped, are these instances no longer global?
