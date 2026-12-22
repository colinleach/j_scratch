load 'ozans-playlist.ijs'

test_remove_duplicates_test_01=: monad define
  Description=: 'one track occurs twice'
  Task=: 1

  expected=. 'Karma - Taylor Swift' ; 'Tired - Adele'
  assert expected -: remove_duplicates 'Karma - Taylor Swift' ; 'Tired - Adele' ; 'Karma - Taylor Swift'
)

test_remove_duplicates_test_02=: monad define
  Description=: 'no duplicates'
  Task=: 1

  expected=. 'Tired - Adele' ; 'Karma - Taylor Swift' ; 'Selma - Bijelo Dugme'
  assert expected -: remove_duplicates 'Tired - Adele' ; 'Karma - Taylor Swift' ; 'Selma - Bijelo Dugme'
)

test_remove_duplicates_test_03=: monad define
  Description=: 'only one track, three times'
  Task=: 1

  expected=. , < 'Karma - Taylor Swift'
  assert expected -: remove_duplicates 'Karma - Taylor Swift' ; 'Karma - Taylor Swift' ; 'Karma - Taylor Swift'
)

test_remove_duplicates_test_04=: monad define
  Description=: 'the first of each track stays in its place'
  Task=: 1

  expected=. 'Selma - Bijelo Dugme' ; 'Karma - Taylor Swift' ; 'Tired - Adele'
  assert expected -: remove_duplicates 'Selma - Bijelo Dugme' ; 'Karma - Taylor Swift' ; 'Selma - Bijelo Dugme' ; 'Tired - Adele' ; 'Karma - Taylor Swift'
)

test_has_tracks_test_05=: monad define
  Description=: 'one of two tracks is there'
  Task=: 2

  expected=. 1 0
  assert expected -: ('Tired - Adele' ; 'Selma - Bijelo Dugme') has_tracks 'Karma - Taylor Swift' ; 'Tired - Adele'
)

test_has_tracks_test_06=: monad define
  Description=: 'one track that is there'
  Task=: 2

  expected=. , 1
  assert expected -: (, < 'Dr. Funkenstein - Parliament') has_tracks 'Andromeda - Weyes Blood' ; 'Dr. Funkenstein - Parliament'
)

test_has_tracks_test_07=: monad define
  Description=: 'a part of the name is not enough'
  Task=: 2

  expected=. 0 0 1
  assert expected -: ('Selma' ; 'Karma' ; 'Selma - Bijelo Dugme') has_tracks 'Selma - Bijelo Dugme' ; 'Karma - Taylor Swift'
)

test_add_tracks_test_08=: monad define
  Description=: 'one track is new, and one is not'
  Task=: 3

  expected=. 'Karma - Taylor Swift' ; 'Tired - Adele' ; 'Selma - Bijelo Dugme'
  assert expected -: ('Selma - Bijelo Dugme' ; 'Karma - Taylor Swift') add_tracks 'Karma - Taylor Swift' ; 'Tired - Adele'
)

test_add_tracks_test_09=: monad define
  Description=: 'two new tracks'
  Task=: 3

  expected=. 'Selma - Bijelo Dugme' ; 'Andromeda - Weyes Blood' ; 'Dr. Funkenstein - Parliament'
  assert expected -: ('Andromeda - Weyes Blood' ; 'Dr. Funkenstein - Parliament') add_tracks , < 'Selma - Bijelo Dugme'
)

test_add_tracks_test_10=: monad define
  Description=: 'the track is already there'
  Task=: 3

  expected=. , < 'Selma - Bijelo Dugme'
  assert expected -: (, < 'Selma - Bijelo Dugme') add_tracks , < 'Selma - Bijelo Dugme'
)

test_add_tracks_test_11=: monad define
  Description=: 'a new track, twice'
  Task=: 3

  expected=. 'Karma - Taylor Swift' ; 'Andromeda - Weyes Blood'
  assert expected -: ('Andromeda - Weyes Blood' ; 'Andromeda - Weyes Blood') add_tracks , < 'Karma - Taylor Swift'
)

test_delete_tracks_test_12=: monad define
  Description=: 'delete one of three tracks'
  Task=: 4

  expected=. 'Tired - Adele' ; 'Andromeda - Weyes Blood'
  assert expected -: ('Karma - Taylor Swift' ; 'Selma - Bijelo Dugme') delete_tracks 'Karma - Taylor Swift' ; 'Tired - Adele' ; 'Andromeda - Weyes Blood'
)

test_delete_tracks_test_13=: monad define
  Description=: 'the track to delete is not there'
  Task=: 4

  expected=. 'Tired - Adele' ; 'Andromeda - Weyes Blood'
  assert expected -: (, < 'Selma - Bijelo Dugme') delete_tracks 'Tired - Adele' ; 'Andromeda - Weyes Blood'
)

test_delete_tracks_test_14=: monad define
  Description=: 'delete every track'
  Task=: 4

  expected=. 0 $ a:
  assert expected -: ('Andromeda - Weyes Blood' ; 'Tired - Adele') delete_tracks 'Tired - Adele' ; 'Andromeda - Weyes Blood'
)

test_common_tracks_test_15=: monad define
  Description=: 'two common tracks, in the order of the first playlist'
  Task=: 5

  expected=. 'Karma - Taylor Swift' ; 'Selma - Bijelo Dugme'
  assert expected -: ('Karma - Taylor Swift' ; 'Tired - Adele' ; 'Selma - Bijelo Dugme') common_tracks 'Selma - Bijelo Dugme' ; 'Karma - Taylor Swift'
)

test_common_tracks_test_16=: monad define
  Description=: 'one common track'
  Task=: 5

  expected=. , < 'Karma - Taylor Swift'
  assert expected -: ('Karma - Taylor Swift' ; 'Tired - Adele') common_tracks 'Andromeda - Weyes Blood' ; 'Karma - Taylor Swift' ; 'Selma - Bijelo Dugme'
)

test_common_tracks_test_17=: monad define
  Description=: 'no common tracks'
  Task=: 5

  expected=. 0 $ a:
  assert expected -: ('Karma - Taylor Swift' ; 'Tired - Adele') common_tracks 'Selma - Bijelo Dugme' ; 'Andromeda - Weyes Blood'
)

test_tracks_to_swap_test_18=: monad define
  Description=: 'one track from each playlist'
  Task=: 6

  expected=. 'Tired - Adele' ; 'Selma - Bijelo Dugme'
  assert expected -: ('Karma - Taylor Swift' ; 'Tired - Adele') tracks_to_swap 'Selma - Bijelo Dugme' ; 'Karma - Taylor Swift'
)

test_tracks_to_swap_test_19=: monad define
  Description=: 'all the tracks are different'
  Task=: 6

  expected=. 'Karma - Taylor Swift' ; 'Tired - Adele' ; 'Selma - Bijelo Dugme' ; 'Andromeda - Weyes Blood'
  assert expected -: ('Karma - Taylor Swift' ; 'Tired - Adele') tracks_to_swap 'Selma - Bijelo Dugme' ; 'Andromeda - Weyes Blood'
)

test_tracks_to_swap_test_20=: monad define
  Description=: 'only the second playlist has something new'
  Task=: 6

  expected=. , < 'Dr. Funkenstein - Parliament'
  assert expected -: ('Karma - Taylor Swift' ; 'Tired - Adele') tracks_to_swap 'Tired - Adele' ; 'Dr. Funkenstein - Parliament' ; 'Karma - Taylor Swift'
)

test_tracks_to_swap_test_21=: monad define
  Description=: 'nothing to swap'
  Task=: 6

  expected=. 0 $ a:
  assert expected -: ('Karma - Taylor Swift' ; 'Tired - Adele') tracks_to_swap 'Tired - Adele' ; 'Karma - Taylor Swift'
)

test_is_same_playlist_test_22=: monad define
  Description=: 'the same tracks in a different order'
  Task=: 7

  expected=. 1
  assert expected -: ('Karma - Taylor Swift' ; 'Tired - Adele' ; 'Selma - Bijelo Dugme') is_same_playlist 'Tired - Adele' ; 'Selma - Bijelo Dugme' ; 'Karma - Taylor Swift'
)

test_is_same_playlist_test_23=: monad define
  Description=: 'the first playlist has more tracks'
  Task=: 7

  expected=. 0
  assert expected -: ('Karma - Taylor Swift' ; 'Tired - Adele' ; 'Selma - Bijelo Dugme') is_same_playlist 'Tired - Adele' ; 'Karma - Taylor Swift'
)

test_is_same_playlist_test_24=: monad define
  Description=: 'the second playlist has more tracks'
  Task=: 7

  expected=. 0
  assert expected -: ('Karma - Taylor Swift' ; 'Tired - Adele') is_same_playlist 'Tired - Adele' ; 'Karma - Taylor Swift' ; 'Selma - Bijelo Dugme'
)

test_is_same_playlist_test_25=: monad define
  Description=: 'one track is different'
  Task=: 7

  expected=. 0
  assert expected -: ('Karma - Taylor Swift' ; 'Tired - Adele') is_same_playlist 'Tired - Adele' ; 'Andromeda - Weyes Blood'
)
