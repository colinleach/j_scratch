# Instructions

In this exercise, you will write some verbs that help a developer to clean up the names in a program.

The names have been typed by many different people, with spaces, digits and dots in them.
At the end, they should all be in *camelCase*, such as `myFirstName`, where every word after the first one starts with a capital letter.

In every task, the name is the argument `y`: a string of ASCII characters, which may be empty.

## 1. Remove the spaces and digits

Define the monad `remove_extras`.
It returns the string without any spaces or digits.

```j
   remove_extras ' my name 2b '
mynameb
```

## 2. Replace the dots

Define the monad `dots_to_hyphens`.
It returns the string with a hyphen, `-`, in the place of every dot, `.`.

```j
   dots_to_hyphens 'first.name.x'
first-name-x
```

## 3. Find the small letters

Define the monad `is_small_letter`.
It returns a list with `1` for each character that is one of the letters `a` to `z`, and `0` for each other one.

```j
   is_small_letter 'aB-z'
1 0 0 1
```

## 4. Find the characters after a hyphen

Define the monad `after_hyphen`.
It returns a list with `1` for each character that comes directly after a hyphen, and `0` for each other one.
For an empty string, the result is an empty list.

```j
   after_hyphen 'my-first-name'
0 0 0 1 0 0 0 0 0 1 0 0 0
```

## 5. Make some letters capital

Define the dyad `capitalize`, whose arguments are:

- `x`: a list of `0` and `1`, with the same length as `y`;
- `y`: a string.

It returns the string with a capital letter in the place of every small letter for which `x` has a `1`.
Characters that are not small letters stay the same.

```j
   1 0 0 1 1 capitalize 'ab-c-'
Ab-C-
```

## 6. Clean up a name

Define the monad `clean`.
It returns the name after these steps, in this order:

1. Remove all spaces and digits.
2. Replace every dot by a hyphen.
3. Make every small letter that comes directly after a hyphen a capital letter.
4. Remove all hyphens.

```j
   clean ' my.first-name 2'
myFirstName
```
