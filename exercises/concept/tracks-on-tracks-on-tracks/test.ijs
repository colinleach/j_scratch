load 'tracks-on-tracks-on-tracks.ijs'

test_existing_list_test_01=: monad define
  Description=: 'the three languages on the paper'
  Task=: 1

  expected=. 'F#' ; 'Clojure' ; 'Haskell'
  assert expected -: existing_list
)

test_read_languages_test_02=: monad define
  Description=: 'three names'
  Task=: 2

  expected=. 'Elm' ; 'Rust' ; 'Nim'
  assert expected -: read_languages 'Elm Rust Nim'
)

test_read_languages_test_03=: monad define
  Description=: 'two names'
  Task=: 2

  expected=. 'Haskell' ; 'OCaml'
  assert expected -: read_languages 'Haskell OCaml'
)

test_read_languages_test_04=: monad define
  Description=: 'only one name'
  Task=: 2

  expected=. , < 'Julia'
  assert expected -: read_languages 'Julia'
)

test_add_language_test_05=: monad define
  Description=: 'add to a list of two languages'
  Task=: 3

  expected=. 'TypeScript' ; 'JavaScript' ; 'CoffeeScript'
  assert expected -: 'TypeScript' add_language 'JavaScript' ; 'CoffeeScript'
)

test_add_language_test_06=: monad define
  Description=: 'add to a list with one language'
  Task=: 3

  expected=. 'Nim' ; 'F#'
  assert expected -: 'Nim' add_language , < 'F#'
)

test_next_language_test_07=: monad define
  Description=: 'the first of three languages'
  Task=: 4

  expected=. 'Nim'
  assert expected -: next_language 'Nim' ; 'Elm' ; 'Rust'
)

test_next_language_test_08=: monad define
  Description=: 'the only language'
  Task=: 4

  expected=. 'Haskell'
  assert expected -: next_language , < 'Haskell'
)

test_has_language_test_09=: monad define
  Description=: 'the language is in the list'
  Task=: 5

  expected=. 1
  assert expected -: 'Elm' has_language 'Nim' ; 'Elm' ; 'Rust'
)

test_has_language_test_10=: monad define
  Description=: 'the language is not in the list'
  Task=: 5

  expected=. 0
  assert expected -: 'Zig' has_language 'Nim' ; 'Elm' ; 'Rust'
)

test_has_language_test_11=: monad define
  Description=: 'only a part of the name is in the list'
  Task=: 5

  expected=. 0
  assert expected -: 'Java' has_language 'JavaScript' ; 'Rust'
)

test_is_exciting_test_12=: monad define
  Description=: 'F# is the first of many'
  Task=: 6

  expected=. 1
  assert expected -: is_exciting 'F#' ; 'Nim' ; 'Elm' ; 'Rust' ; 'Lua'
)

test_is_exciting_test_13=: monad define
  Description=: 'F# is the only language'
  Task=: 6

  expected=. 1
  assert expected -: is_exciting , < 'F#'
)

test_is_exciting_test_14=: monad define
  Description=: 'F# is the second of two'
  Task=: 6

  expected=. 1
  assert expected -: is_exciting 'Nim' ; 'F#'
)

test_is_exciting_test_15=: monad define
  Description=: 'F# is the second of three'
  Task=: 6

  expected=. 1
  assert expected -: is_exciting 'Nim' ; 'F#' ; 'Elm'
)

test_is_exciting_test_16=: monad define
  Description=: 'F# is the second of four'
  Task=: 6

  expected=. 0
  assert expected -: is_exciting 'Nim' ; 'F#' ; 'Elm' ; 'Rust'
)

test_is_exciting_test_17=: monad define
  Description=: 'F# is the third of three'
  Task=: 6

  expected=. 0
  assert expected -: is_exciting 'Nim' ; 'Elm' ; 'F#'
)

test_is_exciting_test_18=: monad define
  Description=: 'F# is not in the list'
  Task=: 6

  expected=. 0
  assert expected -: is_exciting 'Nim' ; 'Elm'
)

test_is_exciting_test_19=: monad define
  Description=: 'one language, but not F#'
  Task=: 6

  expected=. 0
  assert expected -: is_exciting , < 'Nim'
)

test_count_stickers_test_20=: monad define
  Description=: 'three languages'
  Task=: 7

  expected=. 10
  assert expected -: count_stickers 'Nim' ; 'Elm' ; 'Rust'
)

test_count_stickers_test_21=: monad define
  Description=: 'one language'
  Task=: 7

  expected=. 7
  assert expected -: count_stickers , < 'Haskell'
)
