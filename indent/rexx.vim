" Vim indent file
" Language: REXX
" Maintainer: Ed Sweeney

if exists("b:did_indent")
  finish
endif
let b:did_indent = 1

setlocal indentexpr=GetRexxIndent()
setlocal indentkeys+=0=END,0=THEN,0=ELSE,0=OTHERWISE,0=WHEN

if exists("*GetRexxIndent")
  finish
endif

function! GetRexxIndent()
  let lnum = prevnonblank(v:lnum - 1)
  if lnum == 0
    return 0
  endif

  let prev_line = getline(lnum)
  let curr_line = getline(v:lnum)
  let ind = indent(lnum)

  " Increase indent after DO (with optional qualifiers)
  if prev_line =~? '^\s*\<DO\>\s*'
    let ind += shiftwidth()
  endif

  " Increase indent after THEN (at end of line or alone)
  if prev_line =~? '\<THEN\>\s*$'
    let ind += shiftwidth()
  endif

  " Increase indent after ELSE (at end of line or alone)
  if prev_line =~? '\<ELSE\>\s*$'
    let ind += shiftwidth()
  endif

  " Increase indent after SELECT
  if prev_line =~? '^\s*\<SELECT\>\s*$'
    let ind += shiftwidth()
  endif

  " Increase indent after OTHERWISE (at end of line)
  if prev_line =~? '^\s*\<OTHERWISE\>\s*$'
    let ind += shiftwidth()
  endif

  " Increase indent after label:
  if prev_line =~? '^\s*\w\+\s*:\s*$'
    let ind += shiftwidth()
  endif

  " Decrease indent for END
  if curr_line =~? '^\s*\<END\>'
    let ind -= shiftwidth()
  endif

  " Decrease indent for ELSE (dedent to match IF level)
  if curr_line =~? '^\s*\<ELSE\>'
    let ind -= shiftwidth()
  endif

  " Decrease indent for OTHERWISE
  if curr_line =~? '^\s*\<OTHERWISE\>'
    let ind -= shiftwidth()
  endif

  " Decrease indent for WHEN (after first WHEN at SELECT level)
  if curr_line =~? '^\s*\<WHEN\>'
    " Only dedent if previous line was indented content, not SELECT itself
    if prev_line !~? '^\s*\<SELECT\>'
      let ind -= shiftwidth()
    endif
  endif

  return ind < 0 ? 0 : ind
endfunction
