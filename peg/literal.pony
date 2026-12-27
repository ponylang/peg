// Short alias for `Literal`.
type L is Literal

class Literal is Parser
  """
  Matches an exact string literal in the source text.
  """
  let _text: String

  new val create(from: String) =>
    _text = from

  fun parse(
    source: Source,
    offset: USize = 0,
    tree: Bool = true,
    hidden: Parser = NoParser)
    : ParseResult
  =>
    let from = skip_hidden(source, offset, hidden)

    if source.content.at(_text, from.isize()) then
      result(source, offset, from, _text.size(), tree)
    else
      (from - offset, this)
    end

  fun error_msg(): String => _text
