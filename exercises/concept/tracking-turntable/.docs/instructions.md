# Instructions

A company is making a new turntable for records, which can jump from one track to another.
Nobody knows why this is a good thing, but they need help to move the needle to the right place.

The needle can move to the right and to the left, and forwards and backwards.
Its position is given by two numbers, which start at the center of the record: how far it is to the right, and how far it is up.
You decide to put both of them into one complex number.

The record itself turns around its center, so for some calculations, an angle is easier to use.
All angles are in radians, against the direction of a clock.

Your results may have tiny errors, such as `3.67394e_16` where you expect `0`.
The tests accept them, so do not round anything.

## 1. Make a position

Define the dyad `to_position`, whose arguments are:

- `x`: how far the needle is to the right, a real number;
- `y`: how far it is up, a real number.

It returns the position as a complex number.

```j
   4.5 to_position _7.3
4.5j_7.3
```

## 2. Get the two numbers back

Define the monad `coordinates`.
Its argument `y` is a position, a complex number.
It returns a list of two real numbers: how far the position is to the right, and how far it is up.

```j
   coordinates 4.5j_7.3
4.5 _7.3
```

## 3. Make a position from an angle

Define the dyad `from_angle`, whose arguments are:

- `x`: the distance from the center;
- `y`: the angle.

It returns the position as a complex number.

```j
   2 from_angle 0.5
1.75517j0.958851
```

## 4. Measure a distance

Define the dyad `distance`.
Both arguments are positions, complex numbers.
It returns the distance between them, a real number.

```j
   1j1 distance 4j5
5
```

## 5. Turn the record

Define the dyad `rotate`, whose arguments are:

- `x`: an angle;
- `y`: a position, a complex number.

It returns the position after it has been turned around the center by this angle.

```j
   0.5 rotate 2j1
1.27574j1.83643
```

## 6. Move away from the center

Define the dyad `move_out`, whose arguments are:

- `x`: a distance;
- `y`: a position, a complex number that is not the center.

It returns the position that is further away from the center by this distance, in the same direction.
If the distance is negative, the position moves towards the center.

```j
   5 move_out 3j4
6j8
```

## 7. Find the song

The turntable tells you how to get from the needle to the start of a song.

Define the dyad `find_song`, whose arguments are:

- `x`: a list of two numbers: how far the needle has to move away from the center, and by which angle it has to turn;
- `y`: the position of the needle, a complex number that is not the center.

It returns the new position as a complex number.

```j
   5 0.5 find_song 3j4
1.43009j9.89721
```
