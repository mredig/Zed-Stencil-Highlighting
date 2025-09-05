; Bracket matching for Stencil templates

; Standard brackets
("(" @open ")" @close)
("[" @open "]" @close)
("{" @open "}" @close)

; Stencil template delimiters
("{%" @open "%}" @close)
("{{" @open "}}" @close)
("{#" @open "#}" @close)

; Quote pairs
("\"" @open "\"" @close)
("'" @open "'" @close)

; HTML tags (for mixed HTML/Stencil content)
("<" @open ">" @close)

; Block-level constructs
("if" @open "endif" @close)
("for" @open "endfor" @close)
("block" @open "endblock" @close)
("macro" @open "endmacro" @close)
("call" @open "endcall" @close)
("filter" @open "endfilter" @close)
("raw" @open "endraw" @close)