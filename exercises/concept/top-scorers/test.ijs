load 'top-scorers.ijs'

test_count_goals_test_01=: monad define
  Description=: 'two players'
  Task=: 1

  expected=. 2 1
  assert expected -: count_goals 'Betty' ; 'Cedd' ; 'Betty'
)

test_count_goals_test_02=: monad define
  Description=: 'three players'
  Task=: 1

  expected=. 2 3 1
  assert expected -: count_goals 'Cedd' ; 'Betty' ; 'Cedd' ; 'Betty' ; 'Mario' ; 'Betty'
)

test_count_goals_test_03=: monad define
  Description=: 'only one goal'
  Task=: 1

  expected=. , 1
  assert expected -: count_goals , < 'Mario'
)

test_count_goals_test_04=: monad define
  Description=: 'only one player'
  Task=: 1

  expected=. , 3
  assert expected -: count_goals 'Mario' ; 'Mario' ; 'Mario'
)

test_make_tally_test_05=: monad define
  Description=: 'a tally with two players'
  Task=: 2

  expected=. ('Betty' ; 'Cedd') ; 2 1
  assert expected -: make_tally 'Betty' ; 'Cedd' ; 'Betty'
)

test_make_tally_test_06=: monad define
  Description=: 'the order is not alphabetical'
  Task=: 2

  expected=. ('Mario' ; 'Cedd' ; 'Betty') ; 1 3 2
  assert expected -: make_tally 'Mario' ; 'Cedd' ; 'Betty' ; 'Cedd' ; 'Betty' ; 'Cedd'
)

test_make_tally_test_07=: monad define
  Description=: 'a tally with one player'
  Task=: 2

  expected=. (, < 'Betty') ; , 1
  assert expected -: make_tally , < 'Betty'
)

test_significant_players_test_08=: monad define
  Description=: 'one player has two goals'
  Task=: 3

  expected=. , < 'Betty'
  assert expected -: 2 significant_players 'Betty' ; 'Cedd' ; 'Betty'
)

test_significant_players_test_09=: monad define
  Description=: 'two of three players'
  Task=: 3

  expected=. 'Cedd' ; 'Betty'
  assert expected -: 2 significant_players 'Mario' ; 'Cedd' ; 'Betty' ; 'Cedd' ; 'Betty' ; 'Cedd'
)

test_significant_players_test_10=: monad define
  Description=: 'every player has at least one goal'
  Task=: 3

  expected=. 'Mario' ; 'Cedd'
  assert expected -: 1 significant_players 'Mario' ; 'Cedd' ; 'Mario'
)

test_significant_players_test_11=: monad define
  Description=: 'no player has enough goals'
  Task=: 3

  expected=. ''
  assert expected -: 4 significant_players 'Mario' ; 'Cedd' ; 'Mario'
)

test_total_points_test_12=: monad define
  Description=: 'two players shoot three times'
  Task=: 4

  expected=. 7 5
  assert expected -: ('Betty' ; 'Cedd' ; 'Betty') total_points 3 5 4
)

test_total_points_test_13=: monad define
  Description=: 'three players shoot six times'
  Task=: 4

  expected=. 6 9 0
  assert expected -: ('Cedd' ; 'Betty' ; 'Cedd' ; 'Betty' ; 'Mario' ; 'Betty') total_points 1 2 5 3 0 4
)

test_total_points_test_14=: monad define
  Description=: 'one player'
  Task=: 4

  expected=. , 10
  assert expected -: ('Betty' ; 'Betty') total_points 4 6
)

test_longest_shots_test_15=: monad define
  Description=: 'the longest of two shots'
  Task=: 5

  expected=. 20 16.5
  assert expected -: ('Betty' ; 'Cedd' ; 'Betty') longest_shots 11 16.5 20
)

test_longest_shots_test_16=: monad define
  Description=: 'the longest of six shots'
  Task=: 5

  expected=. 18 25 9
  assert expected -: ('Cedd' ; 'Betty' ; 'Cedd' ; 'Betty' ; 'Mario' ; 'Betty') longest_shots 18 25 12.5 11 9 24
)

test_combine_games_test_17=: monad define
  Description=: 'one player scores in both games'
  Task=: 6

  expected=. ('Betty' ; 'Cedd' ; 'Mario') ; 4 1 3
  assert expected -: (('Betty' ; 'Cedd') ; 2 1) combine_games ('Betty' ; 'Mario') ; 2 3
)

test_combine_games_test_18=: monad define
  Description=: 'different players in each game'
  Task=: 6

  expected=. ('Mario' ; 'Betty') ; 5 2
  assert expected -: ((, < 'Mario') ; , 5) combine_games (, < 'Betty') ; , 2
)

test_combine_games_test_19=: monad define
  Description=: 'the same players in a different order'
  Task=: 6

  expected=. ('Betty' ; 'Cedd' ; 'Mario') ; 11 22 33
  assert expected -: (('Betty' ; 'Cedd' ; 'Mario') ; 1 2 3) combine_games ('Mario' ; 'Betty' ; 'Cedd') ; 30 10 20
)

test_format_tally_test_20=: monad define
  Description=: 'a report about two players'
  Task=: 7

  expected=. 'Betty: 2, Cedd: 1'
  assert expected -: format_tally ('Betty' ; 'Cedd') ; 2 1
)

test_format_tally_test_21=: monad define
  Description=: 'a report about one player'
  Task=: 7

  expected=. 'Mario: 12'
  assert expected -: format_tally (, < 'Mario') ; , 12
)

test_format_tally_test_22=: monad define
  Description=: 'a report about three players'
  Task=: 7

  expected=. 'Mario: 10, Betty: 0, Cedd: 7'
  assert expected -: format_tally ('Mario' ; 'Betty' ; 'Cedd') ; 10 0 7
)
