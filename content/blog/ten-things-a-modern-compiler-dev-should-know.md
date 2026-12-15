+++
title = "Ten Edicts of Modern Compiler Design"
description = "A short list of lessons learned from building the Flix compiler."
date = 2026-12-15
authors = ["Magnus Madsen"]

[taxonomies]
tags = ["compilers", "language-design", "flix"]
+++

1. **Use CSTs, not ASTs.** The compiler must always be able to reproduce the exact source code, comments included. Never desugar any language construct until after type inference.
2. **Make every frontend phase resilient.** Every phase must tolerate syntax errors, unresolved symbols, arity mismatches, and duplicate declarations. Every syntactic category (declarations, expressions, types, kinds, ...) must support explicit error nodes. Compilation must continue: malformed input is not a special case, but the order of the day.
3. **Make it constraint-based.** Use a constraint-based approach whenever possible—phases like type inference and monomorphization should follow a clean *collect, solve, zonk* pipeline.
4. **Start every phase with a fine-grained `parMap`.** Every compiler phase should begin with a `parMap` over a small program unit—such as a single function—never an entire source file. Design the language itself to support this granularity. For Flix, a fully saturated parallel frontend is the difference between 75,000 and 350,000 LOC/sec.
