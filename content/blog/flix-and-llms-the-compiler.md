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

- We are programming language researchers: it is literally our responsibility to
  develop and understand the mathematical theory that underpins the compiler, and
  to ensure that it is correct.
- We never allow an LLM to do programming language design. We design on the
  whiteboard, and then have LLMs carefully implement our designs.
- We manually review every single line of code. We know the codebase and its
  architecture, and we never merge code that we do not understand.
- We view source code as an asset _and_ a liability. At about 130,000 lines of
  code, the Flix compiler is reasonably small, and we aim to keep it that way. In
  fact, we want both the compiler and the standard library to slightly shrink.

To uphold these principles, we follow a rigorous software development process:

- For minor bugs, we let LLMs search for the cause, propose a fix, and add a test.
  We do the same for minor improvements, such as changes to the API documentation
  generator or tweaks to the language server. Such PRs are often less than a
  hundred lines of code and are quick to review.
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

Historically, the Flix compiler has been written by academics and students. In
our opinion, today's LLMs write better code than the average BSc or MSc student.[^1]
The upshot is that, under careful supervision, new code is generally of higher
quality.

Lastly, we have started using LLMs to write concise design documents that
describe how a specific feature is implemented (e.g. [Type Inference for the Read
and Write Heap
Effects](https://github.com/flix/flix/blob/master/docs/HEAP-EFFECT-INFERENCE.typ)).
Each document is three to four pages long and written for experts with intimate
knowledge of the Flix compiler. We prefer [Typst](https://typst.app/) to Markdown
because we want diagrams, proper mathematical formulas, and type rules. We could
always have written such documents ourselves, but our bandwidth was constrained by
writing research papers. Now, LLMs draft them from the implementation plans and
the source code. As with our code, we review them carefully, and we aggressively
cut anything an expert already knows.[^2]

> **In conclusion, Flix is not AI slop. LLMs may help us write the code, but we
> design the language, understand its theory, and review the source code.**

[^1]: Interestingly, LLMs are better at understanding and following the
    architecture and invariants of the Flix compiler than the average BSc student.
    After all, a BSc student has only four months to learn the compiler, implement
    a project, and write a thesis.

[^2]: As of 2026, LLMs are incredibly chatty. We cut that right out.
