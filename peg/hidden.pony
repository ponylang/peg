class Hidden is Parser
  """
  A hidden channel is used to specify whitespace, comments, and any other
  lexical tokens that should be discarded from the input stream. This replaces
  the hidden channel.
  """
  let _a: Parser
  let _hide: Parser

  new create(a: Parser, hide': Parser) =>
    _a = a
    _hide = hide'

  fun parse(
    source: Source,
    offset: USize = 0,
    tree: Bool = true,
    hidden: Parser = NoParser)
    : ParseResult
  =>
    match \exhaustive\ _a.parse(source, offset, tree, _hide)
    | (let advance: USize, let r: ParseOK) =>
      let from = skip_hidden(source, offset + advance, _hide)
      (from - offset, r)
    | (let advance: USize, let r: Parser) => (advance, r)
    end
