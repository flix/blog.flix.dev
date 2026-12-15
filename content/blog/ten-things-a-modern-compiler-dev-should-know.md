+++
title = "Ten Things a Modern Compiler Dev Should Know"
description = "A short list of lessons learned from building the Flix compiler."
date = 2026-12-15
authors = ["Magnus Madsen"]

[taxonomies]
tags = ["compilers", "language-design", "flix"]
+++

A short list of X things a modern compiler developer should know.

- **Start every phase with a fine-grained `parMap`.** Every compiler phase should begin with a `parMap` over a small program unit—such as a single function—never an entire source file. Design the language itself to support this granularity.
- **Write one compiler, not two.** Never write a new compiler for IDE services. Production builds and editor support belong in the same compiler.
- **No desugaring in the frontend.** Never desugar a language construct until the entire frontend, including type inference, has completed.
- **Use concrete syntax trees, not ASTs.** Your syntax trees must be concrete and able to reproduce the source code verbatim, including comments.
- **Make it constraint-based.** Use a constraint-based approach whenever possible—phases like type inference and monomorphization should follow a clean *collect, solve, zonk* pipeline.
- **Build resilience in from day one.** Every frontend phase must tolerate missing symbols, mismatched arities, and duplicate declarations. Never abort a phase—always produce a syntax tree, even in the presence of errors.
