+++
title = "Flix and LLMs: The Compiler"
description = ""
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

