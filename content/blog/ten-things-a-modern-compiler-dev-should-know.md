+++
title = "Ten Things a Modern Compiler Dev Should Know"
description = "A short list of lessons learned from building the Flix compiler."
date = 2026-12-15
authors = ["Magnus Madsen"]

[taxonomies]
tags = ["compilers", "language-design", "flix"]
+++

A short list of X things a modern compiler developer should know.

The following assumes that the compiler is a phase-based translator over
immutable ASTs.




Notes:

- Constraint-based everything (name resolution, type inference, monomorphization)
- No desugaring!
- Resillience must be built in from the get.
- Try to ensure that every phase begins with parIncMap
- Dont reuse old bad ideas (unary plus etc)
- Dont writw two compilers
