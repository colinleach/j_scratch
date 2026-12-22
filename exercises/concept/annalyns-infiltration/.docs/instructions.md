# Instructions

In this exercise, you will be writing some logic for a video game that a friend is developing.

The game's main character is Annalyn, a brave girl with a fierce and loyal pet dog.
Unfortunately, disaster strikes: her best friend is kidnapped while searching for berries in the forest.
Annalyn sets out to find and free her friend, and sometimes takes her dog with her.

She finds the camp where her friend is a prisoner.
There are two kidnappers: a mighty knight and a cunning archer.

The game shows the player some options for what to do next.
For each option, you will write a verb that says whether the game should show it.

Every argument and every result in this exercise is `1` for true or `0` for false.

## 1. Check if a fast attack is possible

Annalyn can make a fast attack if the knight is asleep, because he needs time to put on his armor.

Define the monad `can_do_fast_attack`.
Its argument `y` says whether the knight is awake.
It returns `1` if a fast attack is possible, and `0` otherwise.

```j
   can_do_fast_attack 1
0
```

## 2. Check if both kidnappers are asleep

Define the dyad `kidnappers_asleep`, whose arguments are:

- `x`: whether the knight is awake;
- `y`: whether the archer is awake.

It returns `1` if both of them are asleep, and `0` otherwise.

```j
   0 kidnappers_asleep 1
0
```

## 3. Check if spying is useful

Spying on the camp is useful if at least one of the three people in it is awake.
Otherwise, there is nothing to hear.

Define the dyad `can_spy`, whose arguments are:

- `x`: whether both kidnappers are asleep, which is the result of the previous task;
- `y`: whether the prisoner is awake.

It returns `1` if at least one person is awake, and `0` otherwise.

```j
   1 can_spy 0
0
```

## 4. Check if Annalyn can signal the prisoner

Annalyn can signal her friend with bird sounds, if her friend is awake to hear them.
The archer knows bird signals too, so he has to be asleep.

Define the dyad `can_signal_prisoner`, whose arguments are:

- `x`: whether the archer is awake;
- `y`: whether the prisoner is awake.

It returns `1` if the signal is possible, and `0` otherwise.

```j
   0 can_signal_prisoner 1
1
```

## 5. Check if the prisoner can be freed

The prisoner has answered the signal, so she is awake, and the archer is asleep.
Now only the knight can stop them.
If he is awake, Annalyn can free her friend only with the help of the dog, because the knight is afraid of it.

Define the dyad `can_free_prisoner`, whose arguments are:

- `x`: whether the knight is awake;
- `y`: whether the dog is present.

It returns `1` if Annalyn can free her friend, and `0` otherwise.

```j
   1 can_free_prisoner 0
0
```

## 6. Check if a kidnapper can be distracted

Annalyn can throw a stone into the bushes, to make a kidnapper leave the camp.
This works only if exactly one of the two is awake.
If both are awake, one of them stays on guard, and if both are asleep, nobody hears the stone.

Define the dyad `can_distract_kidnapper`, whose arguments are:

- `x`: whether the knight is awake;
- `y`: whether the archer is awake.

It returns `1` if exactly one kidnapper is awake, and `0` otherwise.
Try it with only the verbs from this concept.

```j
   1 can_distract_kidnapper 0
1
```
