# Instructions

You have been hired as an Assistant Production Engineer in a company that produces quilts for turtles.

Orders come in during the day, and each order has a customer and a quantity.
The next morning, they are processed before the production starts.

You can go home with full pay as soon as all the orders are finished.
Each order is made on a machine of its own, and it takes time to set up a machine.
If the largest orders start first, the smaller ones can catch up later, and the whole work takes less time.
So you decide to write some verbs that sort the orders, and go home early to knit a sweater for your turtle.

The quantities are a list of whole numbers.
The customers are a string, with one letter for each customer, in the same order as the quantities.
There is always at least one order.

## 1. Sort the quantities

Define the monad `sort_quantities`.
Its argument `y` is the list of quantities.
It returns the quantities sorted from the largest to the smallest.

```j
   sort_quantities 8 9 5 6
9 8 6 5
```

## 2. Pick the largest orders

Define the dyad `largest_orders`, whose arguments are:

- `x`: how many orders to pick, which is not more than there are;
- `y`: the list of quantities.

It returns a list with the `x` largest quantities, starting with the largest.

```j
   2 largest_orders 8 9 5 6
9 8
```

## 3. Find the production order

Define the monad `production_order`.
Its argument `y` is the list of quantities.
It returns the indexes of the orders, starting with the index of the largest order.
If two orders have the same quantity, the one that came in first is made first.

```j
   production_order 8 9 5 6
1 0 3 2
```

## 4. Sort the customers

Define the dyad `sort_customers`, whose arguments are:

- `x`: the string of customers;
- `y`: the list of quantities.

It returns the customers in the order of production, starting with the customer who has the largest order.

```j
   'abcd' sort_customers 8 9 5 6
badc
```

## 5. Tell the customers their place

The customers want to know when their quilts will be made.

Define the monad `place_in_queue`.
Its argument `y` is the list of quantities.
It returns a list with the place of each order in the production, in the same order as `y`.
The place of the largest order is `1`.

```j
   place_in_queue 20 5 31
2 3 1
```

## 6. Restore the original order

The finished quilts have to be shipped in the order in which the orders came in.

Define the dyad `restore_order`, whose arguments are:

- `x`: the customers in the order of production, as in task 4;
- `y`: the production order, as in task 3.

It returns the customers in their original order.

```j
   'cab' restore_order 2 0 1
abc
```
