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

We use LLMs for ~~[automatic
programming](https://en.wikipedia.org/wiki/Automatic_programming)~~ agentic
programming (in 2026, who doesn't?), but we are in control and guided by a few
principles:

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
- For large features, we have LLMs write an implementation plan, which we iterate
  on until we are happy with it. The plan splits the work into multiple PRs, and
  we try to keep each one to less than 200 lines of code. A large feature may
  require 30-50 PRs, merged over weeks or even months. We ensure that each PR is
  meaningful on its own and passes the full test suite and the community build.
- For well-scoped tasks, such as performance improvements, we sometimes ask LLMs
  to implement and benchmark multiple ideas. We then review only the fastest
  implementations that are small and respect the compiler's abstractions. Even
  small changes can have a significant impact on performance, and the risk is low,
  because they do not change the behavior of the compiler.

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
