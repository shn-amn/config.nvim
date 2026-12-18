; extends

; Highlight SQL inside Python strings.
;
; 1. Content sniffing: any string whose content starts (after whitespace
;    or punctuation, including newlines) with a SQL keyword.
((string_content) @injection.content
  (#match? @injection.content "^\\c[^a-zA-Z0-9_]*(SELECT|INSERT|UPDATE|DELETE|WITH|CREATE|ALTER|DROP|TRUNCATE|MERGE|REPLACE|EXPLAIN)")
  (#set! injection.language "sql"))

; 2. DB-API style calls: cursor.execute("""..."""), executemany, executescript.
((call
    function: (attribute
      attribute: (identifier) @_method)
    arguments: (argument_list
      (string
        (string_content) @injection.content)))
  (#any-of? @_method "execute" "executemany" "executescript")
  (#set! injection.language "sql"))

; 3. SQLAlchemy: text("SELECT ...").
((call
    function: (identifier) @_func
    arguments: (argument_list
      (string
        (string_content) @injection.content)))
  (#any-of? @_func "text")
  (#set! injection.language "sql"))
