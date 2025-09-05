; Indentation rules for Stencil templates
; This file defines how automatic indentation should work

; Block-level constructs that should indent their contents
(if_statement) @indent
(for_statement) @indent
(block_statement) @indent
(macro_statement) @indent
(call_statement) @indent
(filter_statement) @indent

; Specific end markers for block constructs
("endif" @end) @indent
("endfor" @end) @indent
("endblock" @end) @indent
("endmacro" @end) @indent
("endcall" @end) @indent
("endfilter" @end) @indent

; HTML elements should indent their content
(element) @indent

; HTML end tags
(end_tag) @end

; Bracketed expressions and arrays
(array "]" @end) @indent
(object "}" @end) @indent

; Function calls with multiple parameters
(function_call
  "(" @start
  ")" @end) @indent

; Template expressions that span multiple lines
(template_expression
  "{{" @start
  "}}" @end) @indent

; Template statements that span multiple lines
(template_statement
  "{%" @start
  "%}" @end) @indent

; Else and elif should outdent from their parent if/elif
("else") @outdent
("elif") @outdent

; Comments that are on their own line don't affect indentation
(comment_statement) @ignore

; Raw blocks preserve their internal formatting
(raw_statement) @ignore