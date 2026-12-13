+++
title = "What Is the Signature of Main Anyway?"
description = "A look at how the signature of main has evolved over the years."
date = 2026-12-12
authors = ["Magnus Madsen"]

[taxonomies]
tags = ["effects", "language-design", "flix"]
+++

In this blog post, we take a look at how the signature of `main` has changed, and how those changes illustrate the evolution of the Flix programming language.

### Before the Dawn of Time

```flix
def main(): String = …
```

`main` took no formal parameters and could return a value of almost any type that could be printed (as the REPL would print it). Since Flix did not yet have traits (type classes), the set of types that could be returned was rather ad hoc.

### February 2020: Flix gains a simple polymorphic purity system

```flix
def main(): String & Impure
```

Flix gained a simple polymorphic type and effect system. A function could be either `Pure` or `Impure` (i.e. it may have any effect), and `main` was always impure. The syntax `&` is used to separate the type part from the effect part.

### January 2021: A traditional main with arguments and exit code

```flix
def main(args: Array[String]): Int32 & Impure
```

`main` gained a shape familiar to most programmers: it took an array of program arguments and returned an `Int32`, which was used as the exit code.

### April 2022: the array disappears again

```flix
def main(): Int32 & Impure
```

The `Array[String]` parameter was removed. Command-line arguments now come from the `Impure` function `Env.getArgs()`, making them available everywhere in the program without threading them through.

### August 2022: `\ IO`

```flix
def main(): Unit \ IO
```

`Impure` was renamed to the shorter `IO`. The effect separator changed from `&` to `\`. This is the signature most Flix programmers know today.

### December 2024: richer built-in primitive effects

```flix
def main(): Unit \ {Chan, NonDet, IO}
```

By then, Flix had nine primitive built-in effects (which cannot be handled): `Chan`, `Env`, `Exec`, `FsRead`, `FsWrite`, `IO`, `Net`, `NonDet` and `Sys`. The signature of `main` now showed what it can do.

### March 2026: effect handlers and default handlers

```flix
def main(): Unit \ Console
```

By then, Flix had user-defined effects and effect handlers. The Flix standard library was massively expanded with effects, including `Fs` (36 effects), `Net` (7), `Sys` (4), `Time` (2) and `Math` (2). Default handlers let the runtime handle library effects for you, so `main` can declare effects that aren't `IO`. The library additions of that month are full of signatures like `\ { Clock, Http, Logger, IO }`.

### June 2026: Unit, and only Unit

```flix
pub def main(): Unit \ { NonDet, IO }
```

`main` must now return `Unit`, which ends the exit-code return that began in 2021.
---

## What the history shows

Over ten years, `main` moved from a value you evaluate to an action you run. Its effects went from hidden, to `@ Impure`, to `& Impure`, to `\ IO`, to precise effect rows. The Java habits are gone: arguments come from `Env.getArgs()`, and `main` returns `Unit`.
