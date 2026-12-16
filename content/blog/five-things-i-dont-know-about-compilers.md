+++
title = "Five Things I Don't Know About Compilers"
description = "Open problems I have run into while working on the Flix compiler."
date = 2026-12-16
authors = ["Magnus Madsen"]

[taxonomies]
tags = ["compilers", "language-design", "flix"]
+++

Here at the end of 2026 are seven questions I have about Flix:

4. Are block comments a [mistake](https://futhark-lang.org/blog/2017-10-10-block-comments-are-a-bad-idea.html)?

5. **How do I implement a stateful REPL?** I see three at least major challenges: (a) The REPL
   can change declarations (e.g. trait declarations or effect declarations) and
   (b) the REPL has to hold values, including lambdas. How can that be
   reconciled? 

3. How should I rank type and trait completions in autocomplete? For example, when typing `def foo(s: S)` What completion order should be used for S? Does String (type).  Set (type and moduke), SemiGroup (trait and module) come first? Do I have to resort to frequentist heurtisics? 

2. How can I store ASTs/IRs on disk in a format that is quiker to read than rerunning the frontned on the sourcode? In particular, under the assumption that the disk format could be corrupted or malicious? 

1. How can I  ensure deterministic output? Specifically, monomorphization and lambda lifting,  are parallel under dynamic schelding (cannot know how many threads are there) and rely on GenSym for fresh names. Hence, two runs may assign different unique names. 

6. How can I make the tail recursive and terminator checker see through `|>`? E.g. a call `xs |> loop(f) could be tail recursive and terminating, but is not syntactic. The problem is not specifically to |> (which is library defined), but when programmers themselves define similar functions, e.g. <|, ||>, <|| and so on. 

7. How can I support reference identity as equality with correct effect tracking? (For example, can I have a set of structs identified by their reference? What does my Eq trait look like? What 
about its instances? Given that mutable memory s region scoped are these instances no longer global?)
