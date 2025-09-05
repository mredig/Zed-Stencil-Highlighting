; Code injections for Stencil templates
; This file defines how to handle mixed content within Stencil templates

; Inject HTML content in the main document
((text) @injection.content
 (#set! injection.language "html"))

; Handle Stencil expressions and statements as embedded content
(template_expression
  (expression) @injection.content
  (#set! injection.language "stencil-expression"))

(template_statement
  (statement) @injection.content
  (#set! injection.language "stencil-statement"))

; Handle raw blocks as literal content
(raw_statement
  content: (raw_content) @injection.content
  (#set! injection.language "text"))

; CSS injection in style tags
(element
  (start_tag
    (tag_name) @_tag_name
    (#eq? @_tag_name "style"))
  (text) @injection.content
  (#set! injection.language "css"))

; JavaScript injection in script tags
(element
  (start_tag
    (tag_name) @_tag_name
    (#eq? @_tag_name "script"))
  (text) @injection.content
  (#set! injection.language "javascript"))

; Handle inline CSS in style attributes
(attribute
  (attribute_name) @_attr_name
  (#eq? @_attr_name "style")
  (quoted_attribute_value
    (attribute_value) @injection.content
    (#set! injection.language "css")))

; Stencil comments should be treated as comments
(comment_statement
  content: (comment_content) @injection.content
  (#set! injection.language "comment"))