require 'regex'

NB. y: message
is_command=: monad define
  '(?i)^chatbot\b' rxin y
)

NB. y: message
remove_emojis=: monad define
  ('emoji\d+' ; '') rxrplc y
)

NB. y: message
tidy_spaces=: monad define
  (' +' ; ' ') rxrplc y
)

NB. y: string
is_phone_number=: monad define
  '\(\+\d{2}\) \d{3}-\d{3}-\d{3}' rxeq y
)

NB. y: message
find_websites=: monad define
  '[A-Za-z0-9]+(\.[A-Za-z0-9]+)+' rxall y
)

NB. y: name such as Smith, John
greet=: monad define
  first=. '\w+$' rxfirst y
  last=. '^\w+' rxfirst y
  'Nice to meet you, ' , first , ' ' , last
)
