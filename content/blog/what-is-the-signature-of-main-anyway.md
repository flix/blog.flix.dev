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

### January 2021: A JVM-style main

```flix
def main(_args: Array[String]): Int32 & Impure
```

`main` got a fixed shape that a Java programmer would recognise: it took the arguments as an array and returned an exit code. Most programs named the parameter `_args` and never used it.

### April 2022: the array goes away

```flix
def main(): Int32 & Impure
```

The `Array[String]` parameter was removed. Command-line arguments now come from `Env.getArgs()`.

### April 2022: returning Unit

```flix
def main(): Unit & Impure
```

Four days later, the examples moved to a `Unit` return. `Int32` exit codes were still accepted, and they stayed accepted for several more years.

### August 2022: `\ IO`

```flix
def main(): Unit \ IO
```

The big effect-syntax rename replaced `& Impure` with `\ IO`. This is the signature most Flix programmers know today.

### December 2024: richer effect rows

```flix
def main(): Unit \ {Chan, NonDet, IO}
```

`main` started declaring what it actually does. `Sys`, `Net` and `Exec` soon showed up in effect rows too.

### June 2025: the `+` spelling

```flix
def main(): Unit \ IO + Sys + Net
```

A union spelling of effect rows appears in some examples, but braces are still the usual form.

### March 2026: default handlers

```flix
def main(): Unit \ Console
```

Default handlers let the runtime handle library effects for you, so `main` can declare effects that aren't `IO`. The library additions of that month are full of signatures like `\ { Clock, Http, Logger, IO }`.

### June 2026: Unit, and only Unit

```flix
pub def main(): Unit \ { NonDet, IO }
```

`main` must now return `Unit`, which ends the exit-code return that began in 2021. This is the current rule.

---

## What the history shows

Over ten years, `main` moved from a value you evaluate to an action you run. Its effects went from hidden, to `@ Impure`, to `& Impure`, to `\ IO`, to precise effect rows. The Java habits are gone: arguments come from `Env.getArgs()`, and `main` returns `Unit`.
