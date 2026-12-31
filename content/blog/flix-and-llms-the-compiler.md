+++
title = "Flix and LLMs: The Compiler"
description = "A look at how we use LLMs to develop the Flix compiler without turning it into AI slop."
date = 2026-12-30
authors = ["Magnus Madsen"]

[taxonomies]
tags = ["llms", "compilers", "flix"]
+++

_This is the first part of a two-part series on Flix and LLMs. The second part
will discuss the future of programming language design and agentic programming._

> **Flix is not, and _will not_ be, AI slop.**

We use LLMs for
~~[automatic](https://en.wikipedia.org/wiki/Automatic_programming)~~ agentic
programming. In 2026, who doesn't? But we remain in control by following a few
principles:

- We are programming language researchers: it is literally our responsibility to
  develop and understand the mathematical theory that underpins the compiler, and
  to ensure that it is correct.
- We never allow an LLM to do programming language design. We design on the
  whiteboard,[^1] and then have LLMs carefully implement our designs.
- We manually review every single line of code. We know the codebase and its
  architecture, and we never merge code that we do not understand.
- We view source code as an asset _and_ a liability. At about 130,000 lines of
  code, the Flix compiler is reasonably small, and we aim to keep it that way.

To uphold these principles, we follow a rigorous software development process:

- For minor bugs, we let an LLM search for the cause, propose a fix, and add a
  test. We do the same for minor improvements, such as low-risk changes to the
  language server or HTML API documentor. Such PRs are often less than a hundred
  lines of code and are quick to review.
- For large features, we have LLMs write an implementation plan, which we iterate
  on until we are happy with it. The plan splits the work into multiple PRs, and
  we try to keep each one to less than 200 lines of code. A large feature may
  require 30-50 PRs, merged over weeks or even months. We ensure that each PR is
  meaningful on its own and passes the full test suite and the community build.
- For well-scoped tasks, such as performance improvements, we sometimes ask LLMs
  to implement and benchmark multiple ideas. We then review the fastest
  implementations that are small and respect the compiler's abstractions.

The upshot is that the Flix compiler is **_human-understood software_**:
software where humans take responsibility for its design and implementation.
Otherwise, we risk ending up like [pilots who no longer understand their own
aircraft](https://www.vanityfair.com/news/business/2014/10/air-france-flight-447-crash).

Historically, the Flix compiler has been written by academics and students. In
our opinion, today's LLMs write better code than the average BSc or MSc student.[^2]
Consequently, with careful prompting and review, LLM-generated code is often of
higher quality. However, such prompting and review require an expert background
in programming language theory.

Beyond writing code, we have also started using LLMs to draft concise design
documents that describe how a specific feature is implemented (see e.g. [Type
Inference for the Read and Write Heap
Effects](https://github.com/flix/flix/blob/master/docs/HEAP-EFFECT-INFERENCE.typ)).[^3]
Each document is three to four pages long and written for readers with a
background in programming language theory and intimate knowledge of the Flix
compiler. We could write such documents ourselves, but our time is largely spent
writing research papers. Now, LLMs draft them from our implementation plans and
source code. We still review them carefully and edit them to keep them
succinct.[^4]

In conclusion:

> **Flix is not, and _will not_ be, AI slop. LLMs may help us write the source
> code, but we design the language, understand its theory, and review its code.**

[^1]: The whiteboard has never once told us that we are absolutely right.

[^2]: LLMs are typically better at understanding and following the architecture
    and invariants of the Flix compiler than the average BSc student.
    After all, a BSc student has only four months to learn the compiler, implement
    a project, and write a thesis.

[^3]: We prefer [Typst](https://typst.app/) to Markdown because we want
    diagrams, mathematical formulas, and type and effect rules.

[^4]: As of 2026, LLMs are incredibly chatty. We cut that right out.
