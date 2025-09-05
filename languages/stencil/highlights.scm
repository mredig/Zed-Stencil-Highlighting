; Syntax highlighting for Stencil templates

; Template delimiters
"{{" @punctuation.special
"}}" @punctuation.special
"{%" @punctuation.special
"%}" @punctuation.special
"{#" @punctuation.special
"#}" @punctuation.special

; Template expressions - {{ variable }}
(expression
  (expression_content) @variable)

; Template statements - {% if condition %}
(statement
  (statement_content) @keyword)

; Comments - {# comment #}
(comment
  (comment_content)? @comment)

; Plain text
(text) @text