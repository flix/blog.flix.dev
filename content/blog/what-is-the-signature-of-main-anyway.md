+++
title = "What Is the Signature of main, Anyway?"
description = "A look at how the signature of main in Flix has evolved over the years."
date = 2026-12-13
authors = ["Magnus Madsen"]

[taxonomies]
tags = ["main", "effects", "language-design", "flix"]
+++

You probably wouldn't think the signature of `main` says much about a
programming language. Yet in Flix, it tells the story of how the language
evolved.

### Before the Dawn of Time

```flix
def main(): String = ...
```

In the earliest days of Flix, `main` took no arguments and could return almost
any printable value (much like a REPL). Since Flix did not yet have traits (type
classes), what counted as "printable" was anyone's guess.

### February 2020: Polymorphic Purity

```flix
def main(): String & Impure = ...
```

A major step forward was when Flix gained a simple [polymorphic type and effect
system](https://dl.acm.org/doi/10.1145/3428222). Every function became either
`Pure` or `Impure` (meaning it could perform any effect), and `main` was
typically `Impure`. The `&` symbol separated the return type from the effect.

### January 2021: Arguments and Exit Codes

```flix
def main(args: Array[String]): Int32 & Impure = ...
```

Next, `main` took on a shape familiar to most programmers: it accepted an array
of command-line arguments as input and returned an `Int32` exit code as output.

### April 2022: The Arguments Disappear Again

```flix
def main(): Unit & Impure = ...
```

But that didn't last long. Just over a year later, both the `Array[String]`
argument and the exit code were gone again. Command-line arguments instead came
from the `Impure` function `Env.getArgs()`, making them available anywhere
without threading them through the program. And `main` could return `Unit` or
any type with a `ToString` instance—printing the result if it wasn't `Unit`.

### August 2022: Impure Becomes IO

```flix
def main(): Unit \ IO = ...
```

Aside from sounding vaguely unclean, `Impure` was simply too long to type over
and over, so it was renamed to the shorter `IO`. The effect separator also
changed from `&` to `\`. That choice later sparked a friendly skirmish with our
colleagues working on [Effekt](https://effekt-lang.org/) over whether [`\` or
`/`](https://github.com/effekt-lang/effekt/issues/182) is the superior slash.

### December 2024: Richer Primitive Effects

```flix
def main(): Unit \ { Exec, FsWrite, Net } = ...
```

Flix expanded beyond a single `IO` effect to nine built-in primitive effects:
`Chan`, `Env`, `Exec`, `FsRead`, `FsWrite`, `IO`, `Net`, `NonDet`, and `Sys`.
The signature of `main` now said something, if still imprecisely, about what the
program could do.

### March 2026: Effect Handlers and Default Handlers

```flix
def main(): Unit \ { FileRead, Logger } = ...
```

Another major step was the arrival of user-defined effects, effect handlers, and
default handlers. Alongside them, the standard library gained dozens of new
effects across `Fs` (36), `Net` (7), `Sys` (4), `Time` (2), and `Math` (2).
Default handlers let the runtime take care of library effects for you, so `main`
no longer had to hide everything behind `IO`.

### June 2026: Unit, and Only Unit

```flix
def main(): Unit \ { Console, Clock } = ...
```

Finally, the `ToString` return values from 2022 were retired: `main` must now
return `Unit`. Want to print something? That is what the `Console` effect is
for.

## The Final Form (For Real This Time)

Today (and hopefully for the rest of eternity), `main` has the signature:

```flix
def main(): Unit \ { ... }
```

where `...` are the effects it uses, provided they have default handlers. For
example:

```flix
def main(): Unit \ { Console, Clock, FileRead, Http } = ...
```

This tells you at a glance that `main` may interact with the console, read the
clock, read files, and make HTTP requests, with the runtime automatically
supplying each effect's default handler.

Command-line arguments come from the `Env` effect, and exiting with a status
code uses the `Exit` effect:

```flix
def main(): Unit \ { Console, Env, Exit } =
    match Env.getArgs() {
        case Nil       => Exit.exit(1)
        case name :: _ => Console.println("Hello ${name}!")
    }
```

As an added bonus, because `Console`, `Env`, and `Exit` are all effects that can
be handled, mocking and testing `main` become trivial.

> **In summary, we believe `main` has finally found its right form: in an
> effect-oriented language, `main` is a function from `Unit` to `Unit` that can
> use any effect with a default handler. In particular, command-line arguments
> and exit codes are just ordinary effects rather than parameters and return
> values.**
