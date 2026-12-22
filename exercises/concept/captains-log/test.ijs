load 'captains-log.ijs'

NB. How far is each number from the nearest whole number?
from_whole=: monad define
  | y - <. 0.5 + y
)

test_random_planet_test_01=: monad define
  Description=: 'a planet is a single character'
  Task=: 1

  result=. random_planet ''
  assert '' -: $ result
  assert result e. 'DHJKLMNRTY'
)

test_random_planet_test_02=: monad define
  Description=: 'every class is possible, and no other'
  Task=: 1

  results=. {{ random_planet '' }}"0 i. 1000
  assert 'DHJKLMNRTY' -: /:~ ~. results
)

test_random_registry_test_03=: monad define
  Description=: 'a registry number has eight characters'
  Task=: 2

  result=. random_registry ''
  assert (, 8) -: $ result
  assert 'NCC-' -: 4 {. result
)

test_random_registry_test_04=: monad define
  Description=: 'every registry number is possible, and no other'
  Task=: 2

  results=. {{ ". 4 }. random_registry '' }}"0 i. 120000
  assert 1000 -: <./ results
  assert 9999 -: >./ results
)

test_random_stardate_test_05=: monad define
  Description=: 'a stardate is a single number'
  Task=: 3

  result=. random_stardate ''
  assert '' -: $ result
  assert (41000 <: result) *. result < 42000
)

test_random_stardate_test_06=: monad define
  Description=: 'stardates come from the whole range'
  Task=: 3

  results=. {{ random_stardate '' }}"0 i. 10000
  assert *./ (41000 <: results) *. results < 42000
  assert 41010 > <./ results
  assert 41990 < >./ results
)

test_random_stardate_test_07=: monad define
  Description=: 'stardates are not rounded'
  Task=: 3

  results=. {{ random_stardate '' }}"0 i. 1000
  assert 990 < # ~. results
  assert 900 < +/ 0.001 < from_whole 10 * results
)

test_rounded_stardate_test_08=: monad define
  Description=: 'rounded stardates have one decimal place'
  Task=: 4

  results=. {{ rounded_stardate '' }}"0 i. 1000
  assert *./ 1e_6 > from_whole 10 * results
  assert 800 < # ~. results
)

test_rounded_stardate_test_09=: monad define
  Description=: 'both ends are possible, and nothing outside'
  Task=: 4

  results=. {{ rounded_stardate '' }}"0 i. 150000
  assert 41000 -: <./ results
  assert 42000 -: >./ results
)

test_rounded_stardate_test_10=: monad define
  Description=: 'the ends have the same chance as the others'
  Task=: 4

  results=. {{ rounded_stardate '' }}"0 i. 2000000
  assert 300 < +/ results e. 41000 42000
)

test_pick_starships_test_11=: monad define
  Description=: 'the starships are from the list'
  Task=: 5

  ships=. 5011 1228 7039 3978 1476
  result=. 2 pick_starships ships
  assert (, 2) -: $ result
  assert *./ result e. ships
)

test_pick_starships_test_12=: monad define
  Description=: 'no starship comes twice'
  Task=: 5

  assert *./ {{ 4 = # ~. 4 pick_starships 5011 1228 7039 3978 1476 }}"0 i. 1000
)

test_pick_starships_test_13=: monad define
  Description=: 'every starship is possible'
  Task=: 5

  results=. {{ 2 pick_starships 5011 1228 7039 3978 1476 }}"0 i. 1000
  assert 1228 1476 3978 5011 7039 -: /:~ ~. , results
)

test_pick_starships_test_14=: monad define
  Description=: 'pick all the starships'
  Task=: 5

  ships=. 5011 1228 7039
  assert 1228 5011 7039 -: /:~ 3 pick_starships ships
)

test_throw_dice_test_15=: monad define
  Description=: 'the total is a single number'
  Task=: 6

  result=. 6 6 20 throw_dice 2
  assert '' -: $ result
)

test_throw_dice_test_16=: monad define
  Description=: 'one die with four sides'
  Task=: 6

  results=. {{ (, 4) throw_dice 0 }}"0 i. 1000
  assert 1 2 3 4 -: /:~ ~. results
)

test_throw_dice_test_17=: monad define
  Description=: 'two dice and a number to add'
  Task=: 6

  results=. {{ 2 6 throw_dice 10 }}"0 i. 1000
  assert 12 13 14 15 16 17 18 -: /:~ ~. results
)

test_throw_dice_test_18=: monad define
  Description=: 'each die is thrown on its own'
  Task=: 6

  results=. {{ 6 6 throw_dice 0 }}"0 i. 1000
  assert (2 + i. 11) -: /:~ ~. results
)

test_throw_dice_test_19=: monad define
  Description=: 'some totals come more often than others'
  Task=: 6

  results=. {{ 6 6 throw_dice 0 }}"0 i. 10000
  assert (+/ results = 7) > 3 * +/ results = 2
)
