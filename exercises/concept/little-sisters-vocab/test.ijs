load 'little-sisters-vocab.ijs'

test_add_prefix_un_test_01=: monad define
  Description=: 'two words'
  Task=: 1

  expected=. 'unhappy' ; 'unmanageable'
  assert expected -: add_prefix_un 'happy' ; 'manageable'
)

test_add_prefix_un_test_02=: monad define
  Description=: 'only one word'
  Task=: 1

  expected=. , < 'unfold'
  assert expected -: add_prefix_un , < 'fold'
)

test_add_prefix_un_test_03=: monad define
  Description=: 'three words'
  Task=: 1

  expected=. 'uneaten' ; 'unlucky' ; 'undo'
  assert expected -: add_prefix_un 'eaten' ; 'lucky' ; 'do'
)

test_count_letters_test_04=: monad define
  Description=: 'the letters of two words'
  Task=: 2

  expected=. 5 10
  assert expected -: count_letters 'happy' ; 'manageable'
)

test_count_letters_test_05=: monad define
  Description=: 'the letters of four words'
  Task=: 2

  expected=. 2 5 3 7
  assert expected -: count_letters 'en' ; 'close' ; 'joy' ; 'lighten'
)

test_count_letters_test_06=: monad define
  Description=: 'the letters of one word'
  Task=: 2

  expected=. , 6
  assert expected -: count_letters , < 'bright'
)

test_make_word_group_test_07=: monad define
  Description=: 'three words with en'
  Task=: 3

  expected=. 'en :: enclose :: enjoy :: enlighten'
  assert expected -: make_word_group 'en' ; 'close' ; 'joy' ; 'lighten'
)

test_make_word_group_test_08=: monad define
  Description=: 'three words with inter'
  Task=: 3

  expected=. 'inter :: intertwine :: interconnected :: interdependent'
  assert expected -: make_word_group 'inter' ; 'twine' ; 'connected' ; 'dependent'
)

test_make_word_group_test_09=: monad define
  Description=: 'one word with auto'
  Task=: 3

  expected=. 'auto :: autograph'
  assert expected -: make_word_group 'auto' ; 'graph'
)

test_remove_suffix_ness_test_10=: monad define
  Description=: 'one word with an i, and one without'
  Task=: 4

  expected=. 'heavy' ; 'sad'
  assert expected -: remove_suffix_ness 'heaviness' ; 'sadness'
)

test_remove_suffix_ness_test_11=: monad define
  Description=: 'an i that is not at the end'
  Task=: 4

  expected=. 'crisp' ; 'silly' ; 'kind'
  assert expected -: remove_suffix_ness 'crispness' ; 'silliness' ; 'kindness'
)

test_remove_suffix_ness_test_12=: monad define
  Description=: 'only one word, with an i before the suffix'
  Task=: 4

  expected=. , < 'happy'
  assert expected -: remove_suffix_ness , < 'happiness'
)

test_make_verb_test_13=: monad define
  Description=: 'the adjective is in the middle'
  Task=: 5

  expected=. 'darken'
  assert expected -: 2 make_verb 'It got dark as the sun set.'
)

test_make_verb_test_14=: monad define
  Description=: 'the adjective is the last word'
  Task=: 5

  expected=. 'brighten'
  assert expected -: _1 make_verb 'I need to make that bright.'
)

test_make_verb_test_15=: monad define
  Description=: 'the adjective is the first word'
  Task=: 5

  expected=. 'Harden'
  assert expected -: 0 make_verb 'Hard steel is useful.'
)

test_make_verb_test_16=: monad define
  Description=: 'the adjective is in the middle, counted from the end'
  Task=: 5

  expected=. 'blacken'
  assert expected -: _3 make_verb 'His expression went black with anger.'
)

test_make_verbs_test_17=: monad define
  Description=: 'two sentences'
  Task=: 6

  expected=. 'darken' ; 'brighten'
  assert expected -: 2 _1 make_verbs 'It got dark today.' ; 'Make that bright.'
)

test_make_verbs_test_18=: monad define
  Description=: 'three sentences'
  Task=: 6

  expected=. 'weaken' ; 'soften' ; 'lighten'
  assert expected -: _1 1 2 make_verbs 'The tea is weak.' ; 'A soft pillow helps.' ; 'This is light.'
)

test_make_verbs_test_19=: monad define
  Description=: 'one sentence'
  Task=: 6

  expected=. , < 'toughen'
  assert expected -: (, 3) make_verbs , < 'The meat was tough.'
)
