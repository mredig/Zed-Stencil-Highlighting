; Outline structure for Stencil templates
; This file defines how to structure the code outline/navigator

; Template blocks - these are major structural elements
(block_statement
  name: (identifier) @name) @item

; Macro definitions - reusable template functions
(macro_statement
  name: (identifier) @name) @item

; Include statements - show what templates are being included
(include_statement
  template: (string) @name) @item
  (#set! kind "include")

; Extends statements - show template inheritance
(extends_statement
  template: (string) @name) @item
  (#set! kind "extends")

; For loops - show iteration contexts
(for_statement
  variable: (identifier) @name
  iterable: (_) @context) @item
  (#set! kind "loop")

; If statements - show conditional blocks
(if_statement
  condition: (_) @context) @item
  (#set! kind "conditional")

; Set statements - variable assignments
(set_statement
  variable: (identifier) @name
  value: (_) @context) @item
  (#set! kind "variable")

; Filter blocks - content transformation
(filter_statement
  filter: (identifier) @name) @item
  (#set! kind "filter")

; Call blocks - macro invocations
(call_statement
  macro: (identifier) @name) @item
  (#set! kind "call")

; HTML elements with ids or classes (for mixed HTML/Stencil)
(element
  (start_tag
    (tag_name) @context
    (attribute
      (attribute_name) @_attr_name
      (#match? @_attr_name "^(id|class)$")
      (quoted_attribute_value
        (attribute_value) @name)))) @item
  (#set! kind "element")

; Comments that look like section headers (e.g., {# === Header === #})
(comment_statement
  content: (comment_content) @name
  (#match? @name "^\\s*={2,}.*={2,}\\s*$")) @item
  (#set! kind "section")