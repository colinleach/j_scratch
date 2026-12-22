# Instructions

In this exercise, you will work with savings accounts.

Once a year, the bank pays interest for the money in an account, or takes some if the balance is negative.
The interest rate depends on the balance.

## 1. Find the interest rate

Define the monad `interest_rate`.
Its argument `y` is the balance.
It returns the interest rate, in percent:

- `3.213` for a negative balance;
- `0.5` for a balance from `0` up to, but not including, `1000`;
- `1.621` for a balance from `1000` up to, but not including, `5000`;
- `2.475` for a balance of `5000` or more.

```j
   interest_rate 200.75
0.5
```

## 2. Calculate the interest

Define the monad `interest`.
Its argument `y` is the balance.
It returns the interest for one year.
The interest for a negative balance is negative.

```j
   interest 200.75
1.00375
```

## 3. Find the balance after one year

Define the monad `next_balance`.
Its argument `y` is the balance.
It returns the balance after the interest for one year has been added.

```j
   next_balance 200.75
201.754
```

J shows only 6 digits.
Do not round the result.

## 4. Find the number of years

The interest is added every year, and the next year you get interest for this money too.

Define the dyad `years_needed`, whose arguments are:

- `x`: the balance that you want to have, a positive number;
- `y`: the balance now, a positive number.

It returns the number of years until the balance is at least `x`.
If you already have enough, this is `0`.

```j
   214.88 years_needed 200.75
14
```

## 5. List the balances

Define the dyad `yearly_balances`, whose arguments are:

- `x`: a number of years, which may be `0`;
- `y`: the balance now.

It returns a list with the balance after each of the next `x` years.
The balance now is not in the list.

```j
   3 yearly_balances 1000
1016.21 1032.68 1049.42
```

## 6. Count the deposits

You put money into a different account from time to time, which pays no interest.

Define the dyad `deposits_needed`, whose arguments are:

- `x`: the balance that you want to have, a positive number;
- `y`: a list with your deposits, in order.

The account is empty at the start.
It returns the number of deposits until the balance is at least `x`, or `_1` if all of them together are not enough.

```j
   100 deposits_needed 40 25 50 10
3
   500 deposits_needed 40 25 50 10
_1
```
