+++
title = "Flix and LLMs: The Compiler"
description = "A look at how we use LLMs to develop the Flix compiler without turning it into AI slop."
date = 2026-12-26
authors = ["Magnus Madsen"]

[taxonomies]
tags = ["llms", "compilers", "flix"]
+++

_This is the first part of a two-part series on Flix and LLMs. The second part
will discuss the future of programming language design and agentic programming._

> **Flix is not, and _will not_ be, AI slop.**

We use LLMs for agentic programming (in 2026, who doesn't?), but we are in
control and guided by a few principles:

- We manually review every single line of code. We know the codebase and its
  architecture, and we never merge code that we do not understand.
- We are programming language researchers: it is literally our responsibility to
  develop and understand the mathematical theory that underpins the compiler, and
  to ensure that it is correct.
- We view source code as an asset _and_ a liability. At about 130,000 lines of
  code, the Flix compiler is reasonably small, and we aim to keep it that way. In
  fact, we want both the compiler and the standard library to slightly shrink.
- We never allow an LLM to do programming language design. We design on the
  whiteboard, and then have LLMs carefully implement our designs.

To uphold these principles, we follow a rigorous software development process:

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

