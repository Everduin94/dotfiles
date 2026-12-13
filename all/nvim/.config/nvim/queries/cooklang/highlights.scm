; The grammar is small, ships no queries, and defines no field names, so
; patterns are positional. YAML frontmatter parses as plain text; only the
; `>> key: value` form is a `metadata` node.

(comment) @comment
(block_comment) @comment

(metadata) @keyword.directive
(metadata (amount) @number)

(ingredient) @string.special
(ingredient (name) @variable)
(ingredient (amount (quantity) @number))
(ingredient (amount (units) @type))

(cookware) @function
(cookware (name) @variable)
(cookware (amount (quantity) @number))

(timer) @constant
(timer (name) @variable)
(timer (amount (quantity) @number))
(timer (amount (units) @type))

(units) @type
(quantity) @number
