# Instructions

You keep the statistics of a football club.
For each game, somebody writes down the name of the player every time there is a goal.

The scorers of a game are a list of boxes, and each box holds the name of a player, as a string.
A player who scores twice is in the list twice.
All names have at least two characters.

In all the results, the players are in the order in which they appear for the first time.

## 1. Count the goals

Define the monad `count_goals`.
Its argument `y` is a list with the scorers.
It returns a list of numbers: how many goals each player has scored.

```j
   count_goals 'Betty' ; 'Cedd' ; 'Betty'
2 1
```

## 2. Make a tally

A list of numbers is not very useful without the names.
A *tally* is a list of two boxes, and has nothing to do with the verb `#` (tally): the first holds a list of boxes with the names, each of them once, and the second holds the list of their goals.

Define the monad `make_tally`.
Its argument `y` is a list with the scorers.
It returns the tally.

```j
   make_tally 'Betty' ; 'Cedd' ; 'Betty'
┌────────────┬───┐
│┌─────┬────┐│2 1│
││Betty│Cedd││   │
│└─────┴────┘│   │
└────────────┴───┘
```

## 3. Find the most important players

Define the dyad `significant_players`, whose arguments are:

- `x`: a number of goals;
- `y`: a list with the scorers.

It returns a list of boxes with the names of the players who have scored at least `x` goals.
If there is no such player, the list is empty.

```j
   2 significant_players 'Betty' ; 'Cedd' ; 'Betty'
┌─────┐
│Betty│
└─────┘
```

## 4. Add up the points

In the training, players get points for each shot.

Define the dyad `total_points`, whose arguments are:

- `x`: a list of boxes with the names of the players, one for each shot;
- `y`: a list with the points for each shot.

It returns a list with the total for each player.

```j
   ('Betty' ; 'Cedd' ; 'Betty') total_points 3 5 4
7 5
```

## 5. Find the longest shots

Define the dyad `longest_shots`, whose arguments are:

- `x`: a list of boxes with the names of the players, one for each shot;
- `y`: a list with the length of each shot in meters.

It returns a list with the length of the longest shot of each player.

```j
   ('Betty' ; 'Cedd' ; 'Betty') longest_shots 11 16.5 20
20 16.5
```

## 6. Combine two games

Define the dyad `combine_games`.
Both arguments are tallies, as in task 2.
It returns one tally with the goals from both games.
The players from `x` come first.

```j
   (('Betty' ; 'Cedd') ; 2 1) combine_games ('Betty' ; 'Mario') ; 2 3
┌──────────────────┬─────┐
│┌─────┬────┬─────┐│4 1 3│
││Betty│Cedd│Mario││     │
│└─────┴────┴─────┘│     │
└──────────────────┴─────┘
```

## 7. Write a report

Define the monad `format_tally`.
Its argument `y` is a tally with at least one player.
It returns a string, with a colon and a space between each name and the number of goals, and a comma and a space between the players.

```j
   format_tally ('Betty' ; 'Cedd') ; 2 1
Betty: 2, Cedd: 1
```
