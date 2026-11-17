; indents.scm for xact (nvim-treesitter indent captures)

; Brace-delimited blocks
[
  (config_block)
  (input_block)
  (table_block)
  (columns_block)
  (dims_block)
] @indent.begin

; Multi-line expressions:
;   name <type>: $fn(
;       arg,
;   );
[
  (column_definition)
  (dim_definition)
  (nrows_definition)
  (dollar_function)
  (parenthesized_expression)
  (index_expression)
] @indent.begin

; Closing delimiters line up with the line that opened them
[
  "}"
  ")"
  "]"
] @indent.branch

"}" @indent.end

[
  (line_comment)
  (block_comment)
] @indent.auto

(ERROR) @indent.auto
