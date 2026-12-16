+++
title = "Five Things I Don't Know About Compilers"
description = "Open problems I have run into while working on the Flix compiler."
date = 2026-12-16
authors = ["Magnus Madsen"]

[taxonomies]
tags = ["compilers", "language-design", "flix"]
+++

Here at the end of 2026 are seven questions I have about Flix:

1. How can we parallelize monomorphization and lambda lifting, which rely on GenSym for fresh names, while still ensuring deterministic output?

2. How can we store the AST on disk in a format that is faster to load than running the frontend, even when the format cannot be trusted?

3. How should we rank type completions in autocomplete?

4. Are block comments a [mistake](https://futhark-lang.org/blog/2017-10-10-block-comments-are-a-bad-idea.html)?

5. How can we implement a stateful REPL?

6. How can we allow tail recursion through `|>`?

7. How can we support reference identity as equality with correct effect tracking?
