## Update to work with ponyc 0.79.0

We've updated peg to work with ponyc 0.79.0. You'll need to update your ponyc to at least 0.79.0 to use this version of peg.

If you have your own `Parser`, ponyc 0.79.0 needs its `parse` to have the same default arguments as the one in the `Parser` trait.

Before:

```pony
fun parse(source: Source, offset: USize, tree: Bool, hidden: Parser)
  : ParseResult
```

After:

```pony
fun parse(
  source: Source,
  offset: USize = 0,
  tree: Bool = true,
  hidden: Parser = NoParser)
  : ParseResult
```

