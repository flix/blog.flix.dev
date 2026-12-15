+++
title = "Ten Edicts of Modern Compiler Design"
description = "A short list of lessons learned from building the Flix compiler."
date = 2026-12-15
authors = ["Magnus Madsen"]

[taxonomies]
tags = ["compilers", "language-design", "flix"]
+++

1. **Use CSTs, not ASTs.** The compiler must always be able to reproduce the exact source code, comments included. Never desugar any language construct until after type inference.
2. **Build resilience in from day one.** Every frontend phase must tolerate missing symbols, mismatched arities, and duplicate declarations. Never abort a phase—always produce a syntax tree, even in the presence of errors.
3. **Make it constraint-based.** Use a constraint-based approach whenever possible—phases like type inference and monomorphization should follow a clean *collect, solve, zonk* pipeline.
4. **Start every phase with a fine-grained `parMap`.** Every compiler phase should begin with a `parMap` over a small program unit—such as a single function—never an entire source file. Design the language itself to support this granularity. For Flix, a fully saturated parallel frontend is the difference between 75,000 and 350,000 LOC/sec.
