; highlights.scm for xact (Neovim / nvim-treesitter capture names)

; ─── Fallback ──────────────────────────────────────────────────
; Bare identifiers in expressions (dim names, input names used as nrows, ...)
(identifier) @variable

; ─── Literals ──────────────────────────────────────────────────
(string) @string
(number) @number
(boolean) @boolean
(time_variable) @variable.builtin

; ─── Comments ──────────────────────────────────────────────────
[
  (line_comment)
  (block_comment)
] @comment @spell

; ─── Keywords ──────────────────────────────────────────────────
[
  "config"
  "input"
  "table"
] @keyword.type

[
  "columns"
  "dims"
  "nrows"
] @keyword

"self" @variable.builtin

; ─── Config ────────────────────────────────────────────────────
(config_key) @property

; ─── Block names ───────────────────────────────────────────────
(input_block
  (identifier) @type)

(table_block
  (identifier) @type)

; ─── Definitions ───────────────────────────────────────────────
(column_definition
  .
  [
    (identifier)
    (string)
  ] @variable.member)

(dim_definition
  .
  [
    (identifier)
    (string)
  ] @variable.parameter)

; ─── Type annotations ──────────────────────────────────────────
(type_name) @type.builtin

(informat_string
  (string) @string.special)

(type_annotation
  [
    "<"
    ">"
  ] @punctuation.bracket)

; ─── References ────────────────────────────────────────────────
; table.subtable.column[index]: every component is a namespace ...
(column_reference
  [
    (identifier)
    (string)
  ] @type)

; ... except the last one, which is the column
(column_reference
  [
    (identifier)
    (string)
  ] @variable.member
  .
  (index_expression))

(column_reference
  [
    (identifier)
    (string)
  ] @variable.member
  .)

(self_reference
  [
    (identifier)
    (string)
  ] @variable.member)

(colon_index) @punctuation.special

; ─── Dollar functions ──────────────────────────────────────────
(dollar_function
  "$" @function.builtin
  (identifier) @function.builtin)

; ─── Operators ─────────────────────────────────────────────────
(binary_expression
  [
    "+"
    "-"
    "*"
    "/"
    "^"
    "=="
    "!="
    "<"
    ">"
    "<="
    ">="
  ] @operator)

(unary_expression
  "-" @operator)

; ─── Punctuation ───────────────────────────────────────────────
[
  "{"
  "}"
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

[
  ":"
  ";"
  ","
  "."
] @punctuation.delimiter
