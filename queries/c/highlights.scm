;; extends

; Types where they are defined; `struct x y;` only uses one.
(struct_specifier name: (type_identifier) @type.definition body: (_))
(union_specifier name: (type_identifier) @type.definition body: (_))
(enum_specifier name: (type_identifier) @type.definition body: (_))

(enumerator name: (identifier) @constant.enum_value)
