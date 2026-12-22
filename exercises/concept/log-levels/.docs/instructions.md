# Instructions

In this exercise, you will be processing log lines.

Each log line is a string in the form `[LEVEL]: MESSAGE`, such as `[ERROR]: Disk full`.

There are three different levels:

- `INFO`
- `WARNING`
- `ERROR`

A log line always has a level and a message.
The message may contain any characters, including `:`, `[` and `]`.

## 1. Get the message from a log line

Define the monad `message`.
Its argument `y` is a log line.
It returns the message as a string, without any spaces at the start or the end.

```j
   message '[ERROR]: Invalid operation'
Invalid operation
   message '[WARNING]:   Disk almost full  '
Disk almost full
```

## 2. Get the level from a log line

Define the monad `log_level`.
Its argument `y` is a log line.
It returns the level as a string, in small letters.

```j
   log_level '[ERROR]: Invalid operation'
error
```

## 3. Reformat a log line

Define the monad `reformat`.
Its argument `y` is a log line.
It returns a string with the message first, and then the level in small letters, between parentheses.

```j
   reformat '[INFO]: Operation completed'
Operation completed (info)
```

## 4. Check the level

Define the dyad `has_level`, whose arguments are:

- `x`: a string with a level, in small letters;
- `y`: a log line.

It returns `1` if the log line has this level, and `0` otherwise.

```j
   'error' has_level '[ERROR]: Disk full'
1
   'error' has_level '[INFO]: No error found'
0
```

## 5. Count a character

Define the dyad `count_character`, whose arguments are:

- `x`: a single character;
- `y`: a log line.

It returns the number of times that the character occurs in the *message*.
Capital and small letters are different characters.

```j
   'o' count_character '[INFO]: Operation completed'
2
```
