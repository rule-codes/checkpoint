# checkpoint

Use this package when a mutable value has to be saved and later put back: a parser that tries one reading and rewinds, or a state machine that undoes a step.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/checkpoint", branch: "main")`
- `.product(name: "Checkpoint", package: "checkpoint")`
- `.product(name: "Checkpoint Test Support", package: "checkpoint")`

## Products

- `Checkpoint` (library)
- `Checkpoint Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Checkpoint

- `ArraySlice.Checkpoint` (struct)
- `Checkpoint` (enum)
- `Checkpoint.Protocol` (typealias)
- `Substring.Checkpoint` (struct)
- `Substring.UTF8View.Checkpoint` (struct)

### Checkpoint_Test_Support

- `Checkpoint.Laws` (enum)

## Laws

- `Checkpoint.Laws.copy(_:_:)`
- `Checkpoint.Laws.equality(_:_:)`
- `Checkpoint.Laws.identity(_:observe:)`
- `Checkpoint.Laws.restore(_:after:observe:)`
- `Checkpoint.Laws.snapshot(_:reassigned:)`
