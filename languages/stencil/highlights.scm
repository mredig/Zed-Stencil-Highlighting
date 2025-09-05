; Stencil template syntax highlighting

; Comments
(comment) @comment

; Template tags and expressions
"{%" @punctuation.special
"%}" @punctuation.special
"{{" @punctuation.special
"}}" @punctuation.special
"{#" @punctuation.special
"#}" @punctuation.special

; Keywords and control flow
(keyword) @keyword
"if" @keyword
"endif" @keyword
"else" @keyword
"elif" @keyword
"for" @keyword
"endfor" @keyword
"in" @keyword
"block" @keyword
"endblock" @keyword
"extends" @keyword
"include" @keyword
"with" @keyword
"as" @keyword
"set" @keyword
"macro" @keyword
"endmacro" @keyword
"call" @keyword
"endcall" @keyword
"filter" @keyword
"endfilter" @keyword
"raw" @keyword
"endraw" @keyword

; Operators
"==" @operator
"!=" @operator
"<=" @operator
">=" @operator
"<" @operator
">" @operator
"+" @operator
"-" @operator
"*" @operator
"/" @operator
"%" @operator
"and" @operator
"or" @operator
"not" @operator
"|" @operator
"=" @operator

; Literals
(string) @string
(number) @number
(boolean) @boolean
"true" @boolean
"false" @boolean
"nil" @constant
"null" @constant

; Variables and identifiers
(identifier) @variable
(property) @property

; Function calls and filters
(function_call
  function: (identifier) @function)

; Template inheritance and includes
(extends_statement
  template: (string) @string.special)

(include_statement
  template: (string) @string.special)

(block_statement
  name: (identifier) @tag)

; Punctuation
"(" @punctuation.bracket
")" @punctuation.bracket
"[" @punctuation.bracket
"]" @punctuation.bracket
"," @punctuation.delimiter
"." @punctuation.delimiter
":" @punctuation.delimiter

; String escapes
(escape_sequence) @string.escape

; HTML content (when mixed with HTML)
(tag_name) @tag
(attribute_name) @attribute
(attribute_value) @string
"<" @punctuation.bracket
">" @punctuation.bracket
"</" @punctuation.bracket
"/>" @punctuation.bracket

; Special Stencil-specific constructs
(template_expression) @embedded
(template_statement) @embedded