# Instructions

Ozan is putting together a playlist for a road trip.
He does not want to hear the same track more than once, but the playlist has become so long that he cannot remember which tracks are already in it.

A playlist is a list of boxes, and each box holds the name of one track, as a string.

## 1. Remove the duplicates

Define the monad `remove_duplicates`.
Its argument `y` is a playlist.
It returns the playlist without duplicates.
Each track stays at the place where it appears first.

```j
   remove_duplicates 'Karma' ; 'Tired' ; 'Karma'
┌─────┬─────┐
│Karma│Tired│
└─────┴─────┘
```

## 2. Check for several tracks

Define the dyad `has_tracks`, whose arguments are:

- `x`: a list of boxes with one or more tracks;
- `y`: a playlist.

It returns a list with `1` for each track in `x` that is in the playlist, and `0` for each other one.

```j
   ('Tired' ; 'Selma') has_tracks 'Karma' ; 'Tired'
1 0
```

## 3. Add tracks

Define the dyad `add_tracks`, whose arguments are:

- `x`: a list of boxes with one or more tracks;
- `y`: a playlist.

It returns the playlist with the new tracks at the end, in the same order as in `x`, and without duplicates.

```j
   ('Selma' ; 'Karma') add_tracks 'Karma' ; 'Tired'
┌─────┬─────┬─────┐
│Karma│Tired│Selma│
└─────┴─────┴─────┘
```

## 4. Delete tracks

Define the dyad `delete_tracks`, whose arguments are:

- `x`: a list of boxes with one or more tracks;
- `y`: a playlist.

It returns the playlist without the tracks in `x`.
Tracks that are not in the playlist are ignored.

```j
   ('Karma' ; 'Selma') delete_tracks 'Karma' ; 'Tired' ; 'Andromeda'
┌─────┬─────────┐
│Tired│Andromeda│
└─────┴─────────┘
```

## 5. Find the common tracks

Ozan meets a new friend, and wonders how similar their tastes are.

Define the dyad `common_tracks`.
Both arguments are playlists without duplicates.
It returns a playlist with the tracks that are in both, in the same order as in `x`.

```j
   ('Karma' ; 'Tired' ; 'Selma') common_tracks 'Selma' ; 'Karma'
┌─────┬─────┐
│Karma│Selma│
└─────┴─────┘
```

## 6. Find the tracks to swap

Ozan and his friend want to show each other something new.

Define the dyad `tracks_to_swap`.
Both arguments are playlists without duplicates.
It returns a playlist with the tracks that are in only one of the playlists: first those from `x`, and then those from `y`.

```j
   ('Karma' ; 'Tired') tracks_to_swap 'Selma' ; 'Karma'
┌─────┬─────┐
│Tired│Selma│
└─────┴─────┘
```

## 7. Compare playlists

Define the dyad `is_same_playlist`.
Both arguments are playlists without duplicates.
It returns `1` if they have the same tracks, in any order, and `0` otherwise, as an atom.

```j
   ('Karma' ; 'Tired') is_same_playlist 'Tired' ; 'Karma'
1
```
