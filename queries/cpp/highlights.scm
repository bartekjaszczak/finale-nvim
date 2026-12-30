;; extends

; Types where they are defined; `struct X x;` only uses one.
(class_specifier name: (type_identifier) @type.definition body: (_))
(struct_specifier name: (type_identifier) @type.definition body: (_))
(union_specifier name: (type_identifier) @type.definition body: (_))
(enum_specifier name: (type_identifier) @type.definition body: (_))

(enumerator name: (identifier) @constant.enum_value)

((comment) @comment.documentation
  (#lua-match? @comment.documentation "^//[/!]"))
