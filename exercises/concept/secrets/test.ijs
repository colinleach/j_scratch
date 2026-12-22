load 'secrets.ijs'

test_from_bits_test_01=: monad define
  Description=: 'read four bits'
  Task=: 1

  expected=. 9
  assert expected -: from_bits 1 0 0 1
)

test_from_bits_test_02=: monad define
  Description=: 'zeros at the beginning do not matter'
  Task=: 1

  expected=. 5
  assert expected -: from_bits 0 0 0 1 0 1
)

test_from_bits_test_03=: monad define
  Description=: 'read many bits'
  Task=: 1

  expected=. 1023
  assert expected -: from_bits 1 1 1 1 1 1 1 1 1 1
)

test_shift_back_test_04=: monad define
  Description=: 'shift back by two'
  Task=: 2

  expected=. 2
  assert expected -: 2 shift_back 9
)

test_shift_back_test_05=: monad define
  Description=: 'shift back by zero'
  Task=: 2

  expected=. 9
  assert expected -: 0 shift_back 9
)

test_shift_back_test_06=: monad define
  Description=: 'shift all the bits away'
  Task=: 2

  expected=. 0
  assert expected -: 4 shift_back 15
)

test_shift_back_test_07=: monad define
  Description=: 'shift several values'
  Task=: 2

  expected=. 1 5 25 127
  assert expected -: 3 shift_back 8 41 200 1023
)

test_set_bits_test_08=: monad define
  Description=: 'set two bits'
  Task=: 3

  expected=. 7
  assert expected -: 5 set_bits 6
)

test_set_bits_test_09=: monad define
  Description=: 'set nothing'
  Task=: 3

  expected=. 6
  assert expected -: 0 set_bits 6
)

test_set_bits_test_10=: monad define
  Description=: 'set bits that are set already'
  Task=: 3

  expected=. 15
  assert expected -: 5 set_bits 15
)

test_set_bits_test_11=: monad define
  Description=: 'set bits of several values'
  Task=: 3

  expected=. 240 255 245
  assert expected -: 240 set_bits 0 15 5
)

test_flip_bits_test_12=: monad define
  Description=: 'flip two bits'
  Task=: 4

  expected=. 9
  assert expected -: 5 flip_bits 12
)

test_flip_bits_test_13=: monad define
  Description=: 'flip nothing'
  Task=: 4

  expected=. 12
  assert expected -: 0 flip_bits 12
)

test_flip_bits_test_14=: monad define
  Description=: 'flip bits of several values'
  Task=: 4

  expected=. 255 0 170
  assert expected -: 255 flip_bits 0 255 85
)

test_clear_bits_test_15=: monad define
  Description=: 'clear two bits'
  Task=: 5

  expected=. 2
  assert expected -: 5 clear_bits 6
)

test_clear_bits_test_16=: monad define
  Description=: 'clear nothing'
  Task=: 5

  expected=. 6
  assert expected -: 0 clear_bits 6
)

test_clear_bits_test_17=: monad define
  Description=: 'clear bits that are clear already'
  Task=: 5

  expected=. 2
  assert expected -: 5 clear_bits 2
)

test_clear_bits_test_18=: monad define
  Description=: 'clear bits of several values'
  Task=: 5

  expected=. 240 0 256
  assert expected -: 15 clear_bits 255 7 256
)

test_to_byte_test_19=: monad define
  Description=: 'show a small number'
  Task=: 6

  expected=. 0 0 0 0 1 0 0 1
  assert expected -: to_byte 9
)

test_to_byte_test_20=: monad define
  Description=: 'show zero'
  Task=: 6

  expected=. 0 0 0 0 0 0 0 0
  assert expected -: to_byte 0
)

test_to_byte_test_21=: monad define
  Description=: 'show the largest number'
  Task=: 6

  expected=. 1 1 1 1 1 1 1 1
  assert expected -: to_byte 255
)

test_decrypt_test_22=: monad define
  Description=: 'decrypt three numbers'
  Task=: 7

  expected=. 4 22 52
  assert expected -: 2 5 3 8 decrypt 9 100 255
)

test_decrypt_test_23=: monad define
  Description=: 'a key that changes nothing'
  Task=: 7

  expected=. 1 2 3
  assert expected -: 0 0 0 0 decrypt 1 2 3
)

test_decrypt_test_24=: monad define
  Description=: 'decrypt a longer message'
  Task=: 7

  expected=. 100 101 106 104 115 108
  assert expected -: 1 96 12 128 decrypt 145 18 77 201 255 0
)

test_decrypt_test_25=: monad define
  Description=: 'the order of the steps matters'
  Task=: 7

  expected=. 4 4
  assert expected -: 1 7 2 1 decrypt 14 15
)
