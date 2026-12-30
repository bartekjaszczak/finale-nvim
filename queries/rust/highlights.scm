;; extends

; Types where they are defined; `impl X` counts, it heads X's methods.
(struct_item name: (type_identifier) @type.definition)
(enum_item name: (type_identifier) @type.definition)
(union_item name: (type_identifier) @type.definition)
(trait_item name: (type_identifier) @type.definition)
(type_item name: (type_identifier) @type.definition)
(impl_item type: (type_identifier) @type.definition)
(impl_item type: (generic_type type: (type_identifier) @type.definition))

(enum_variant name: (identifier) @constant.enum_value)
((identifier) @constant.enum_value
  (#any-of? @constant.enum_value "Some" "None" "Ok" "Err"))

(try_expression "?" @keyword.return)
(for_expression "in" @keyword.closing)
