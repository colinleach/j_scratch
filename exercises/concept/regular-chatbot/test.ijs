load 'regular-chatbot.ijs'

test_is_command_test_01=: monad define
  Description=: 'a command'
  Task=: 1

  expected=. 1
  assert expected -: is_command 'Chatbot, play a song from the 80s.'
)

test_is_command_test_02=: monad define
  Description=: 'uppercase letters'
  Task=: 1

  expected=. 1
  assert expected -: is_command 'CHATBOT, do you have a solution?'
)

test_is_command_test_03=: monad define
  Description=: 'only the word'
  Task=: 1

  expected=. 1
  assert expected -: is_command 'chatbot'
)

test_is_command_test_04=: monad define
  Description=: 'the word is not at the beginning'
  Task=: 1

  expected=. 0
  assert expected -: is_command 'Hey Chatbot, where is the closest pharmacy?'
)

test_is_command_test_05=: monad define
  Description=: 'a longer word'
  Task=: 1

  expected=. 0
  assert expected -: is_command 'Chatbots are fun'
)

test_remove_emojis_test_06=: monad define
  Description=: 'an emoji in the middle'
  Task=: 2

  expected=. 'I love games  a lot'
  assert expected -: remove_emojis 'I love games emoji3465 a lot'
)

test_remove_emojis_test_07=: monad define
  Description=: 'several emojis'
  Task=: 2

  expected=. '  hi '
  assert expected -: remove_emojis 'emoji1 emoji22 hi emoji333'
)

test_remove_emojis_test_08=: monad define
  Description=: 'no emoji'
  Task=: 2

  expected=. 'Nothing to remove here'
  assert expected -: remove_emojis 'Nothing to remove here'
)

test_remove_emojis_test_09=: monad define
  Description=: 'the word without a number'
  Task=: 2

  expected=. 'I like every emoji'
  assert expected -: remove_emojis 'I like every emoji'
)

test_remove_emojis_test_10=: monad define
  Description=: 'a number without the word'
  Task=: 2

  expected=. 'Room 101 is free'
  assert expected -: remove_emojis 'Room 101 is free'
)

test_tidy_spaces_test_11=: monad define
  Description=: 'two spaces'
  Task=: 3

  expected=. 'I love games a lot'
  assert expected -: tidy_spaces 'I love games  a lot'
)

test_tidy_spaces_test_12=: monad define
  Description=: 'many spaces in several places'
  Task=: 3

  expected=. 'a b c d'
  assert expected -: tidy_spaces 'a   b  c     d'
)

test_tidy_spaces_test_13=: monad define
  Description=: 'nothing to tidy up'
  Task=: 3

  expected=. 'a b c'
  assert expected -: tidy_spaces 'a b c'
)

test_is_phone_number_test_14=: monad define
  Description=: 'a correct number'
  Task=: 4

  expected=. 1
  assert expected -: is_phone_number '(+34) 659-771-594'
)

test_is_phone_number_test_15=: monad define
  Description=: 'no country'
  Task=: 4

  expected=. 0
  assert expected -: is_phone_number '659-771-594'
)

test_is_phone_number_test_16=: monad define
  Description=: 'no parentheses'
  Task=: 4

  expected=. 0
  assert expected -: is_phone_number '+34 659-771-594'
)

test_is_phone_number_test_17=: monad define
  Description=: 'a digit is missing'
  Task=: 4

  expected=. 0
  assert expected -: is_phone_number '(+34) 659-771-59'
)

test_is_phone_number_test_18=: monad define
  Description=: 'there is something after it'
  Task=: 4

  expected=. 0
  assert expected -: is_phone_number '(+34) 659-771-594 7'
)

test_is_phone_number_test_19=: monad define
  Description=: 'there is something before it'
  Task=: 4

  expected=. 0
  assert expected -: is_phone_number 'my number: (+34) 659-771-594'
)

test_is_phone_number_test_20=: monad define
  Description=: 'a letter instead of a digit'
  Task=: 4

  expected=. 0
  assert expected -: is_phone_number '(+34) 659-77l-594'
)

test_find_websites_test_21=: monad define
  Description=: 'two websites'
  Task=: 5

  expected=. 'exercism.org' ; 'code.jsoftware.com'
  assert expected -: find_websites 'Look at exercism.org and code.jsoftware.com today'
)

test_find_websites_test_22=: monad define
  Description=: 'one website'
  Task=: 5

  expected=. , <'exercism.org'
  assert expected -: find_websites 'I learned a lot from exercism.org'
)

test_find_websites_test_23=: monad define
  Description=: 'a website with a digit and a capital letter'
  Task=: 5

  expected=. , <'Web2.example.org'
  assert expected -: find_websites 'Try Web2.example.org today'
)

test_find_websites_test_24=: monad define
  Description=: 'a dot at the end of a sentence'
  Task=: 5

  expected=. , <'jsoftware.com'
  assert expected -: find_websites 'My favorite is jsoftware.com.'
)

test_find_websites_test_25=: monad define
  Description=: 'no website'
  Task=: 5

  expected=. 0
  assert expected -: # find_websites 'I do not know any. Sorry.'
)

test_greet_test_26=: monad define
  Description=: 'greet John'
  Task=: 6

  expected=. 'Nice to meet you, John Smith'
  assert expected -: greet 'Smith, John'
)

test_greet_test_27=: monad define
  Description=: 'greet Ada'
  Task=: 6

  expected=. 'Nice to meet you, Ada Lovelace'
  assert expected -: greet 'Lovelace, Ada'
)
