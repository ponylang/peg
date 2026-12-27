class Forward is Parser
  """
  A forwarding parser is used to create mutually recursive parse rules. The
  forwarding parser can be used instead, and is updated when the real parse
  rule is created.
  """
  var _a: Parser = NoParser

  new create() =>
    None

  fun ref update(value: Parser) =>
    """
    Assign the real parser. Called via `()` sugar: `fwd() = real_parser`.
    """
    _a = value

  fun parse(
    source: Source,
    offset: USize = 0,
    tree: Bool = true,
    hidden: Parser = NoParser)
    : ParseResult
  =>
    if _a isnt NoParser then
      _a.parse(source, offset, tree, hidden)
    else
      (0, this)
    end

  fun complete(): Bool =>
    """
    True if a real parser has been assigned via `update()`.
    """
    _a isnt NoParser

  fun error_msg(): String => _a.error_msg()
