+++
title = "Flix and LLMs: The Compiler"
description = "A look at how we use LLMs to develop the Flix compiler without turning it into AI slop."
date = 2026-12-26
authors = ["Magnus Madsen"]

[taxonomies]
tags = ["llms", "compilers", "flix"]
+++

In this blog post, I discuss how we use LLMs to develop the Flix compiler. It is
the first in a planned two-part series. The second post, _Flix and LLMs: The
Language_, will discuss the future of programming language design and agentic
programming.

My greatest worry is that someone will write:

> **Flix is a sloppy, vibe-coded programming language.**

This is _not true_. But it is true that we—probably like most software projects
at the end of 2026—use LLMs and agentic programming to develop the Flix
compiler.

What keeps Flix from being AI slop is that:

- We manually review every single line of code. We retain a full understanding of
  the codebase and its architecture.
- As programming language researchers, we aim to have a full theoretical and
  conceptual understanding of the meta-theory that underpins the implementation
  (e.g. type and effect soundness, and type and effect inference).
- We see source code as a liability. The compiler is currently about 130,000
  lines of code, and the entire project is about 360,000 (including extensive
  tests). We aim to keep it that way.
- **We never allow an LLM to _design_.**

Because of these goals, we must ensure that pull requests are small and
reviewable. To that end, we make heavy use of the following workflow:

- For small features and fixes (e.g. five lines plus tests), we let LLMs explore
  the codebase, suggest a change, and add tests. We can then easily review and
  merge such PRs.
- For large features, we always have LLMs write a design document and
  implementation plan, and split the work into multiple PRs that can be reviewed
  and merged by humans. A typical PR might be 100 lines, with some reaching
  200-300, but ideally no more. We always retain a full understanding of the plan:
  we instruct the LLM what to do, not the other way around. A large feature (say,
  2,000 changed lines) may require 30-50 PRs, which are merged over a week,
  several weeks, or even months.
- For very constrained tasks (e.g. making the parser faster), we sometimes ask
  LLMs to generate ten ideas, and then implement and benchmark all of them. We
  then review only the top three to five. This has led to PRs that change only 50
  lines of code but make a significant difference. Using LLMs for this kind of
  performance engineering is relatively risk-free, because the changes are purely
  internal (e.g. small refactorings that improve efficiency).
- We recently started storing design documents in the repository
  ([example](https://github.com/flix/flix/blob/master/docs/HEAP-EFFECT-INFERENCE.typ)).
  These are essentially summaries of an implementation plan that document, at a
  high level, how a feature is implemented. While they are entirely LLM-written,
  we read them carefully and ask the LLM to adjust them, or to include or drop
  specific aspects, depending on their relevance.
- For fun, we sometimes prompt LLMs to implement features. This always results in
  unusable slop, but it can still be interesting.

We should also remark that the Flix compiler has historically been written by
students (at the BSc, MSc, and PhD levels) and by academics. Undoubtedly, LLMs
now write higher-quality source code than the average BSc student, and even the
average MSc student. Hence, with the process outlined above, the careful use of
LLMs is increasing the overall code quality of the compiler.

In summary, the Flix programming language and its compiler are not AI slop,
precisely because humans retain full understanding of, and full control over, the
language design and implementation.

