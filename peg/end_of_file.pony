class EndOfFile is Parser
  """
  Wraps a parser and requires the entire input to be consumed after it
  matches. If input remains after a successful parse, the parse fails.
  """
  let _a: Parser

  new create(a: Parser) =>
    _a = a

  fun parse(
    source: Source,
    offset: USize = 0,
    tree: Bool = true,
    hidden: Parser = NoParser)
    : ParseResult
  =>
    match \exhaustive\ _a.parse(source, offset, tree, hidden)
    | (let advance: USize, let r: ParseOK) =>
      let from = skip_hidden(source, offset + advance, hidden)
      if from == source.content.size() then
        (from - offset, r)
      else
        (from - offset, this)
      end
    | (let advance: USize, let r: Parser) => (advance, r)
    end

  fun error_msg(): String => "end-of-file"
