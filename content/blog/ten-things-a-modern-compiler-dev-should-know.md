+++
title = "Ten Edicts of Modern Compiler Design"
description = "A short list of lessons learned from building the Flix compiler."
date = 2026-12-15
authors = ["Magnus Madsen"]

[taxonomies]
tags = ["compilers", "language-design", "flix"]
+++

1. **Use concrete syntax trees, not ASTs.** Your syntax trees must be concrete and able to reproduce the source code verbatim, including comments.
2. **Build resilience in from day one.** Every frontend phase must tolerate missing symbols, mismatched arities, and duplicate declarations. Never abort a phase—always produce a syntax tree, even in the presence of errors.
3. **No desugaring in the frontend.** Never desugar a language construct until the entire frontend, including type inference, has completed.
4. **Make it constraint-based.** Use a constraint-based approach whenever possible—phases like type inference and monomorphization should follow a clean *collect, solve, zonk* pipeline.
5. **Start every phase with a fine-grained `parMap`.** Every compiler phase should begin with a `parMap` over a small program unit—such as a single function—never an entire source file. Design the language itself to support this granularity. For Flix, a fully saturated parallel frontend is the difference between 75,000 and 350,000 LOC/sec.
