" Vim syntax file
" Language: REXX
" Maintainer: Ed Sweeney
" Latest Revision: 2025

if exists("b:current_syntax")
  finish
endif

syn case ignore

" Comments — /* ... */ block comments (can be nested)
syn region rexxComment start="/\*" end="\*/" contains=rexxComment,rexxTodo
syn keyword rexxTodo contained TODO FIXME XXX NOTE HACK

" Strings — single-quoted and double-quoted
syn region rexxString start=/'/ end=/'/
syn region rexxString start=/"/ end=/"/

" Hex and binary string literals: 'FF'x, '1010'b
syn match rexxHexString /'\x\+'\s*[xX]/
syn match rexxBinString /'[01 ]\+'\s*[bB]/

" Numbers
syn match rexxNumber "\<\d\+\>"
syn match rexxNumber "\<\d\+\.\d*\>"
syn match rexxNumber "\<\.\d\+\>"
syn match rexxNumber "\<\d\+\.\?\d*[eE][+-]\?\d\+\>"

" Labels (identifier followed by colon at start of line)
syn match rexxLabel "^\s*\w\+\s*:" contains=rexxLabelName
syn match rexxLabelName contained "\w\+"

" Instructions / Keywords
syn keyword rexxKeyword ADDRESS ARG CALL DO DROP END EXIT
syn keyword rexxKeyword IF THEN ELSE
syn keyword rexxKeyword INTERPRET ITERATE LEAVE
syn keyword rexxKeyword NOP NUMERIC OPTIONS
syn keyword rexxKeyword PARSE PROCEDURE PULL PUSH
syn keyword rexxKeyword QUEUE RETURN SAY SELECT
syn keyword rexxKeyword SIGNAL TRACE UPPER
syn keyword rexxKeyword WHEN OTHERWISE
syn keyword rexxKeyword TO BY FOR FOREVER WHILE UNTIL
syn keyword rexxKeyword WITH EXPOSE VALUE NAME ON OFF

" Operators
syn match rexxOperator "\\"
syn match rexxOperator "||"
syn match rexxOperator "//"
syn match rexxOperator "**"
syn match rexxOperator "[+\-*/=<>|&]"
syn match rexxOperator "\<\\\="
syn match rexxOperator ">>="
syn match rexxOperator "<<="
syn match rexxOperator ">>"
syn match rexxOperator "<<"
syn match rexxOperator "\\=="
syn match rexxOperator "\\="
syn match rexxOperator ">="
syn match rexxOperator "<="
syn match rexxOperator "\<>"

" ============================================================================
" Built-in Functions (BIFs)
" ============================================================================

" String functions
syn keyword rexxBuiltin LENGTH SUBSTR LEFT RIGHT POS LASTPOS INDEX
syn keyword rexxBuiltin COPIES REVERSE STRIP SPACE
syn keyword rexxBuiltin OVERLAY INSERT DELSTR
syn keyword rexxBuiltin TRANSLATE CHANGESTR COUNTSTR
syn keyword rexxBuiltin COMPARE ABBREV VERIFY

" Word functions
syn keyword rexxBuiltin WORDS WORD WORDINDEX WORDLENGTH
syn keyword rexxBuiltin SUBWORD WORDPOS DELWORD

" Numeric functions
syn keyword rexxBuiltin ABS SIGN MAX MIN TRUNC FORMAT RANDOM

" Conversion functions
syn keyword rexxBuiltin D2C C2D D2X X2D C2X X2C B2X X2B

" Type and validation functions
syn keyword rexxBuiltin DATATYPE XRANGE

" Numeric setting functions
syn keyword rexxBuiltin DIGITS FORM FUZZ

" Date/time functions
syn keyword rexxBuiltin DATE TIME

" State functions
syn keyword rexxBuiltin CONDITION QUEUED

" Special variables
syn keyword rexxSpecial RC RESULT SIGL

" ============================================================================
" Highlighting
" ============================================================================

hi def link rexxComment Comment
hi def link rexxTodo Todo
hi def link rexxString String
hi def link rexxHexString SpecialChar
hi def link rexxBinString SpecialChar
hi def link rexxNumber Number
hi def link rexxLabelName Function
hi def link rexxKeyword Keyword
hi def link rexxOperator Operator
hi def link rexxBuiltin Function
hi def link rexxSpecial Special

let b:current_syntax = "rexx"
