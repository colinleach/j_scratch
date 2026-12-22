# Instructions

You work at an online fashion boutique store.
You have an idea for the website: it should suggest outfits to the customers.
An outfit is a top together with a bottom, such as a shirt with a pair of jeans.

The clothes are stored in lists:

- The prices of the tops, and the prices of the bottoms, are lists of numbers.
- The colors are strings, with one letter for each piece of clothing, such as `'b'` for blue.

There is always more than one top and more than one bottom.

A table about outfits has a row for each top, and a column for each bottom.

## 1. Add up the outfit prices

Define the dyad `outfit_prices`, whose arguments are:

- `x`: a list with the prices of the tops;
- `y`: a list with the prices of the bottoms.

It returns a table with the price of every outfit.

```j
   35 20 outfit_prices 30 75 40
65 110 75
50  95 60
```

## 2. Find the clashing outfits

An outfit clashes if the top and the bottom have the same color.

Define the dyad `clashes`, whose arguments are:

- `x`: a string with the colors of the tops;
- `y`: a string with the colors of the bottoms.

It returns a table with `1` for every outfit that clashes, and `0` for every other one.

```j
   'bk' clashes 'bkr'
1 0 0
0 1 0
```

## 3. Count the clashing outfits

Define the dyad `count_clashes`, with the same arguments as the previous task.
It returns the number of outfits that clash, as an atom.

```j
   'bk' count_clashes 'bkr'
2
```

## 4. Leave out the clashing outfits

Define the dyad `allowed_prices`, whose arguments are:

- `x`: a table with the clashes, as in task 2;
- `y`: a table with the prices, as in task 1.

It returns a list with the prices of the outfits that do *not* clash.
The outfits with the first top come first, then those with the second top, and so on.

```j
   ('bk' clashes 'bkr') allowed_prices 35 20 outfit_prices 30 75 40
110 75 50 60
```

## 5. Plan a sale

The boutique plans a sale, and wants to compare several discounts.

Define the dyad `sale_prices`, whose arguments are:

- `x`: a list of prices;
- `y`: a list of discounts, as percentages.

It returns a table with a row for each price, and a column for each discount.
Each number is the price after the discount.

```j
   200 80 sale_prices 0 10 25
200 180 150
 80  72  60
```

## 6. Count the outfits that customers can afford

Define the dyad `affordable_outfits`, whose arguments are:

- `x`: a list with the prices of outfits;
- `y`: a list with the budgets of customers.

It returns a list with one number for each customer: how many of the outfits cost no more than the budget.

```j
   65 110 75 50 95 60 affordable_outfits 60 100
2 5
```
