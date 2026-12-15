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
3. **Use constraints.** Implement [type inference](https://gallium.inria.fr/~fpottier/publis/emlti-final.pdf) and [monomorphization](https://doi.org/10.1145/3720472) as constraint problems. *Collect, solve, and zonk.*
4. **Design for small units.** The language itself must ensure that programs consist of small, independent elements—such as individual functions—that can be processed in isolation.
5. **Parallelize every phase.** Every phase must start with a call to `parMap` over a small program unit—such as a single function—never an entire source file. Design the language itself to support this granularity. (In Flix, a fully saturated parallel frontend is the difference between 75,000 and 350,000 LOC/sec.)
6. **Unleash Chaos Monkeys.** Randomly reorder all program constructs in the CST, where order is immaterial, to flush out order-dependent bugs. If code depends on an ordering, force it to specify or sort.
7. **Rigorously track compiler performance.** Measure throughput, phase timings, and memory on every commit (see e.g. [perf.flix.dev](https://perf.flix.dev)).