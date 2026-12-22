; Comments
(doc_comment) @comment.doc
(line_comment) @comment

; Directives & intrinsics
(directive) @preproc
(embed_expression) @preproc
(intrinsic_name) @function.builtin
(flag_name) @attribute
(compiler_flag) @attribute
(field_tag) @attribute
(tag_entry key: (identifier) @property)

; Visibility & keywords
(visibility) @keyword

[
  "use"
  "as"
  "link"
  "if"
  "else"
  "while"
  "each"
  "skip"
  "into"
  "match"
  "default"
  "break"
  "return"
  "throw"
  "defer"
  "co"
  "await"
  "lock"
  "fn"
  "let"
  "const"
  "class"
  "struct"
  "array"
  "slice"
  "of"
  "interface"
  "trait"
  "union"
  "enum"
  "extend"
  "mode"
  "type"
  "alias"
  "value"
  "global"
  "static"
  "extern"
  "export"
  "local"
  "mut"
  "atomic"
  "locked"
  "shared"
  "packed"
  "get"
  "set"
  "group"
  "for"
  "is"
  "is_a"
  "copy"
  "clone"
  "test"
  "synctest"
  "bench"
] @keyword

(continue_statement) @keyword

; Types
(primitive_type) @type.builtin
(type_identifier (qualified_identifier (identifier) @type))
(class_declaration name: (identifier) @type)
(struct_declaration name: (identifier) @type)
(interface_declaration name: (identifier) @type)
(trait_declaration name: (identifier) @type)
(union_declaration name: (identifier) @type)
(enum_declaration name: (identifier) @type)
(mode_declaration name: (identifier) @type)
(type_declaration name: (identifier) @type)
(alias_declaration name: (identifier) @type)
(generic_parameter name: (identifier) @type)

; Functions & methods
(function_declaration name: (identifier) @function)
(getter_declaration name: (identifier) @function.method)
(setter_declaration name: (identifier) @function.method)
(call_expression function: (expression (primary_expression (identifier) @function)))
(call_expression function: (expression (member_expression property: (identifier) @function.method)))

; Fields, parameters, variants
(field_declaration name: (identifier) @property)
(member_expression property: (identifier) @property)
(parameter name: (identifier) @variable.parameter)
(union_variant name: (identifier) @constant)
(enum_item name: (identifier) @constant)
(dot_shorthand (identifier) @constant)

; Builtin constants & literals
(this_expression) @variable.special
(boolean_literal) @boolean
(null_literal) @constant
(magic_constant) @constant
(number_literal) @number
(char_literal) @string
(raw_string_literal) @string
(string_literal) @string
(escape_sequence) @string.escape
(simple_interpolation) @variable
(format_specifier) @string.special

; Punctuation
[
  "(" ")" "[" "]" "{" "}" "<{" ".{"
] @punctuation.bracket

[
  "," "." ":" ";"
] @punctuation.delimiter

[
  "=" "+=" "-=" "*=" "/=" "%=" "&=" "|=" "^=" "<<=" ">>="
  "+" "-" "*" "/" "%" "==" "!=" "<" "<=" ">" ">="
  "&&" "||" "&" "|" "^" "~" "<<" ">>"
  "!" "!?" "?!" "!!" "!>" "??" "?." "=>" "<-" "<--" ".*" ".." "..." "++" "--" "?"
] @operator
