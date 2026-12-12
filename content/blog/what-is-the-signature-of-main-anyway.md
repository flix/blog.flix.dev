+++
title = "What Is the Signature of Main Anyway?"
description = "A look at how the signature of main has evolved over the years."
date = 2026-12-12
authors = ["Magnus Madsen"]

[taxonomies]
tags = ["effects", "language-design", "flix"]
+++

*How Flix's entry point went from an evaluated constant to `Unit \ IO`.*

Every program starts somewhere. In Flix that place is `main`. Its signature has changed shape more than ten times since 2016, and each change records a decision about effects, purity or the JVM.

---

### December 2016: a constant, not a function

*`d59d5db06`, WIP lambda calculus*

```flix
def main: Expression = …
```

`main` had no parameter list. It was a plain constant that the runtime looked up by name and evaluated. In 2017, a commit titled *"Handle when no main function is provided"* made that lookup return `null` when no `main` existed.

### December 2018: main returns a value

*`e8b44210a`, Concurrency (#692)*

```flix
def main(): Int = …
```

`main` got a parameter list and could return almost anything (`Int`, `Str`, `List[Int]`, `Option[Int]`), and the result was printed. It acted like a REPL for showing what a program computes.

### February 2020: the first effect, written with `@`

*`9ae502ad3`, Improvements to Success Variable Elimination (#958)*

```flix
def main(): Int @ Impure
```

For the first time, `main` admitted to doing something impure. This syntax lasted only 13 days.

### February 2020: `@` becomes `&`

*`a55e3573b`, Add Support for Polymorphic Light-Weight Effects (#966)*

```flix
def main(): Int & Impure
```

Polymorphic effects arrived and brought `&` with them. `& Impure` stayed for over two years.

### January 2021: the JVM-style main

*`3faa2e4ed`, Type Signature of Main (#1651)*

```flix
def main(_args: Array[String]): Int32 & Impure
```

`main` got a fixed shape that a Java programmer would recognise: it took the arguments as an array and returned an exit code. Most programs named the parameter `_args` and never used it.

### April 2022: the array goes away

*`00475a3e7`, allow entry point with `Unit` argument and `ToString` return type (#3482)*

```flix
def main(): Int32 & Impure
```

The `Array[String]` parameter was removed. Command-line arguments now come from `Env.getArgs()`.

### April 2022: returning Unit

*`9d1354a45`, update signature of `main` (#3522)*

```flix
def main(): Unit & Impure
```

Four days later, the examples moved to a `Unit` return. `Int32` exit codes were still accepted, and they stayed accepted for several more years.

### August 2022: `\ IO`

*`eecac789c`, `& Impure` to `\ IO` in namespaces `Prelude` (#4391)*

```flix
def main(): Unit \ IO
```

The big effect-syntax rename replaced `& Impure` with `\ IO`. This is the signature most Flix programmers know today.

### December 2024: richer effect rows

*`a8fe1a7e2`, Rework Channel, Sender, and Receiver (#9371)*

```flix
def main(): Unit \ {Chan, NonDet, IO}
```

`main` started declaring what it actually does. `Sys`, `Net` and `Exec` soon showed up in effect rows too.

### June 2025: the `+` spelling

*`e853aa400`, add LangCensus app (#10221)*

```flix
def main(): Unit \ IO + Sys + Net
```

A union spelling of effect rows appears in some examples, but braces are still the usual form.

### March 2026: default handlers

*`948797f14`, add Console prompt helper functions (#12450), building on default handlers (#12004)*

```flix
def main(): Unit \ Console
```

Default handlers let the runtime handle library effects for you, so `main` can declare effects that aren't `IO`. The library additions of that month are full of signatures like `\ { Clock, Http, Logger, IO }`.

### June 2026: Unit, and only Unit

*`5eea0cc11`, require main to return Unit (#12899)*

```flix
pub def main(): Unit \ { NonDet, IO }
```

`main` must now return `Unit`, which ends the exit-code return that began in 2021. This is the current rule.

---

## What the history shows

Over ten years, `main` moved from a value you evaluate to an action you run. Its effects went from hidden, to `@ Impure`, to `& Impure`, to `\ IO`, to precise effect rows. The Java habits are gone: arguments come from `Env.getArgs()`, and `main` returns `Unit`.

*Method: each section is the first appearance of that form among the `def main(` lines added to `.flix` files across 13,519 commits. I checked these against the compiler commits that changed entry-point validation. The two April 2022 sections are described from their commit titles; I didn't read those diffs.*
