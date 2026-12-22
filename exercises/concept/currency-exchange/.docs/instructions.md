# Instructions

Your friend Chandler plans to visit exotic countries all around the world.
Sadly, Chandler's math skills are not good.
He is worried about being cheated at the currency exchanges on his trip, and he wants you to write a currency calculator for him.

All arguments and results are numbers: atoms in the first six tasks, and lists in the last one.

## 1. Estimate the value after an exchange

Define the dyad `exchange_money`, whose arguments are:

- `x`: the exchange rate, which is the price of one unit of the foreign currency;
- `y`: the budget, which is the amount of money that Chandler wants to exchange.

It returns the amount of foreign currency that he will get.

If one euro costs 1.2 dollars, 127.5 dollars are worth 106.25 euros:

```j
   1.2 exchange_money 127.5
106.25
```

## 2. Calculate the money left after an exchange

Define the dyad `get_change`, whose arguments are:

- `x`: the budget before the exchange;
- `y`: the part of the budget that is exchanged.

It returns the amount of money that is left.

```j
   127.5 get_change 120
7.5
```

## 3. Calculate the value of the bills

An exchange booth pays out only in bills of one value, called the *denomination*.

Define the dyad `get_value_of_bills`, whose arguments are:

- `x`: the denomination;
- `y`: the number of bills.

It returns the total value of the bills.

```j
   5 get_value_of_bills 128
640
```

## 4. Calculate the number of bills

Define the dyad `get_number_of_bills`, whose arguments are:

- `x`: the denomination;
- `y`: an amount of money.

It returns the number of *whole* bills that fit into the amount.

```j
   5 get_number_of_bills 127.5
25
```

## 5. Calculate what the booth keeps

The booth keeps the part of the amount that is too small for another bill.

Define the dyad `get_leftover_of_bills`, whose arguments are:

- `x`: the denomination;
- `y`: an amount of money.

It returns the part of the amount that cannot be paid out in bills.

```j
   20 get_leftover_of_bills 127.5
7.5
```

## 6. Add the fee to the exchange rate

A booth also takes a fee, by asking for a higher price than the real exchange rate.
The fee is a percentage of the rate.
With a rate of 1.2 and a fee of 10 percent, the price is 1.32, because 10 percent of 1.2 is 0.12.

Define the dyad `add_fee`, whose arguments are:

- `x`: the fee, as a percentage;
- `y`: the exchange rate.

It returns the rate with the fee added.

```j
   10 add_fee 1.2
1.32
```

## 7. Plan the whole trip

Chandler will exchange money in several countries, and each has its own smallest bill.

Define the dyad `plan_trip`, whose arguments are two lists of the same length, with one item for each country:

- `x`: the denominations;
- `y`: the amounts of money in the local currency.

It returns a list with the total value of the whole bills that he will get in each country.

```j
   20 5 1000 plan_trip 127.5 127.5 4500
120 125 4000
```
