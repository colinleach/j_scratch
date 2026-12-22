load 'log-levels.ijs'

test_message_test_01=: monad define
  Description=: 'message of an error'
  Task=: 1

  expected=. 'Stack overflow'
  assert expected -: message '[ERROR]: Stack overflow'
)

test_message_test_02=: monad define
  Description=: 'message of a warning'
  Task=: 1

  expected=. 'Disk almost full'
  assert expected -: message '[WARNING]: Disk almost full'
)

test_message_test_03=: monad define
  Description=: 'message with spaces around it'
  Task=: 1

  expected=. 'Timezone  not set'
  assert expected -: message '[INFO]:    Timezone  not set   '
)

test_message_test_04=: monad define
  Description=: 'message with a colon and brackets'
  Task=: 1

  expected=. 'Error at 10:45: a[3] is missing'
  assert expected -: message '[ERROR]: Error at 10:45: a[3] is missing'
)

test_log_level_test_05=: monad define
  Description=: 'level of an error'
  Task=: 2

  expected=. 'error'
  assert expected -: log_level '[ERROR]: Disk full'
)

test_log_level_test_06=: monad define
  Description=: 'level of a warning'
  Task=: 2

  expected=. 'warning'
  assert expected -: log_level '[WARNING]: Unsafe password'
)

test_log_level_test_07=: monad define
  Description=: 'level of a line with brackets in the message'
  Task=: 2

  expected=. 'info'
  assert expected -: log_level '[INFO]: Item [7] changed'
)

test_reformat_test_08=: monad define
  Description=: 'reformat a warning'
  Task=: 3

  expected=. 'Decreased performance (warning)'
  assert expected -: reformat '[WARNING]: Decreased performance'
)

test_reformat_test_09=: monad define
  Description=: 'reformat a line of information'
  Task=: 3

  expected=. 'Disk defragmented (info)'
  assert expected -: reformat '[INFO]: Disk defragmented'
)

test_reformat_test_10=: monad define
  Description=: 'reformat a message with spaces around it'
  Task=: 3

  expected=. 'Corrupt disk (error)'
  assert expected -: reformat '[ERROR]:   Corrupt disk  '
)

test_has_level_test_11=: monad define
  Description=: 'the line has this level'
  Task=: 4

  expected=. 1
  assert expected -: 'error' has_level '[ERROR]: Disk full'
)

test_has_level_test_12=: monad define
  Description=: 'the line has another level'
  Task=: 4

  expected=. 0
  assert expected -: 'warning' has_level '[INFO]: warning'
)

test_has_level_test_13=: monad define
  Description=: 'the level is only in the message'
  Task=: 4

  expected=. 0
  assert expected -: 'error' has_level '[INFO]: No error found'
)

test_count_character_test_14=: monad define
  Description=: 'a character that occurs twice'
  Task=: 5

  expected=. 2
  assert expected -: 'o' count_character '[INFO]: Operation completed'
)

test_count_character_test_15=: monad define
  Description=: 'a character that does not occur'
  Task=: 5

  expected=. 0
  assert expected -: 'z' count_character '[INFO]: Operation completed'
)

test_count_character_test_16=: monad define
  Description=: 'a capital letter that also occurs in the level'
  Task=: 5

  expected=. 1
  assert expected -: 'E' count_character '[ERROR]: Every step failed'
)
