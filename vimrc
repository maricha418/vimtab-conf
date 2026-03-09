set expandtab
set tabstop=2
set shiftwidth=2
set softtabstop=2
set autoindent
set showtabline=2
set number
syntax enable

function! TabLine()
  let s = ''
  for i in range(1, bufnr('$'))
    if bufexists(i)
      let name = fnamemodify(bufname(i), ':t')
      if name == ''
       let name = '[untitled]'
      endif

      if i == bufnr('%')
        let s .= '%#TabLine#'
      else
        let s .= '%#TabLineSel#'
      endif

      let s .= ' ' . i . ':' . name . ' '

    endif
  endfor
  return s
endfunction

set tabline=%!TabLine()
