# Hints

## General

- The [Basics concept][concept-basics] shows how to name a noun, and how to define a verb with one argument or two.
- *Learning J* has a chapter about [writing verbs in a file][ref-learning-scripts].
- In each verb, replace only the line between the first line and the `)`.
- A verb has no `return`: the value of its last line is its result.

## 1. Define the expected oven time in minutes

- The [name][ref-primer-name] is already defined, but with the wrong value.

## 2. Calculate the remaining oven time in minutes

- The argument of a [monad][ref-primer-monad] is always called `y`.
- You can use the name from task 1, rather than writing the same number again.
- Subtraction needs its two values in the right order.

## 3. Calculate the preparation time in minutes

- Every layer takes the same time, so this is a multiplication.
- The number 2 can have a name of its own, but it does not need one.

## 4. Calculate the total working time in minutes

- The arguments of a [dyad][ref-primer-dyad] are always called `x` and `y`.
- The total has two parts, and you already have a verb that works out one of them.
- A verb takes everything on its right as its argument.
  If your result is too big, think about the [order][ref-primer-order] in which J works out the line.

[concept-basics]: https://exercism.org/tracks/j/concepts/basics
[ref-learning-scripts]: https://www.jsoftware.com/help/learning/04.htm
[ref-primer-dyad]: https://www.jsoftware.com/help/primer/dyad.htm
[ref-primer-monad]: https://www.jsoftware.com/help/primer/monad.htm
[ref-primer-name]: https://www.jsoftware.com/help/primer/name.htm
[ref-primer-order]: https://www.jsoftware.com/help/primer/order_of_eval.htm
