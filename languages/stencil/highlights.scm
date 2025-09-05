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

; Additional patterns for common Stencil constructs within expressions and statements
((expression_content) @variable
  (#match? @variable "^\\s*[a-zA-Z_][a-zA-Z0-9_.]*\\s*$"))

((expression_content) @string
  (#match? @string "\"[^\"]*\"|'[^']*'"))

((expression_content) @number
  (#match? @number "\\b\\d+(\\.\\d+)?\\b"))

; Statement keywords
((statement_content) @keyword
  (#match? @statement_content "^\\s*(if|endif|else|elif|for|endfor|block|endblock|extends|include|set|macro|endmacro)\\b"))

((statement_content) @operator
  (#match? @statement_content "\\b(and|or|not|in)\\b"))

; Operators in expressions
((expression_content) @operator
  (#match? @expression_content "[=!<>]=?|[+\\-*/]|\\|"))

; String literals in statements and expressions
((statement_content) @string
  (#match? @statement_content "\"[^\"]*\"|'[^']*'"))

((expression_content) @property
  (#match? @expression_content "\\.[a-zA-Z_][a-zA-Z0-9_]*"))