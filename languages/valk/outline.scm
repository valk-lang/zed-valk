(function_declaration
  "fn" @context
  name: (identifier) @name) @item

(getter_declaration
  "get" @context
  name: (identifier) @name) @item

(setter_declaration
  "set" @context
  name: (identifier) @name) @item

(class_declaration
  name: (identifier) @name) @item

(struct_declaration
  name: (identifier) @name) @item

(interface_declaration
  "interface" @context
  name: (identifier) @name) @item

(trait_declaration
  "trait" @context
  name: (identifier) @name) @item

(union_declaration
  "union" @context
  name: (identifier) @name) @item

(enum_declaration
  "enum" @context
  name: (identifier) @name) @item

(mode_declaration
  "mode" @context
  name: (identifier) @name) @item
