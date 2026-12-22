NB. y: name
clean_name=: dltb @: ('- '&charsub)

NB. y: name
first_letter=: {. @: clean_name

NB. y: name
initial=: ,&'.' @: toupper @: first_letter

NB. y: number from 0 to 1
percentage=: ,&'%' @: (0j0&":) @: (100&*)

NB. x, y: names
couple=: dyad define
  '❤ ' , (initial x) , '  +  ' , (initial y) , ' ❤'
)
