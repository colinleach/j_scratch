# Instructions

You are working for a company that is developing a simple robot.
Your task is to write some verbs that control its motion.

The robot has three markers on its body.
Their positions are the *columns* of a matrix with 2 rows: the first row says how far each marker is to the right of the center of the robot, and the second how far it is up.

```text
_1 1 _1
 1 0 _1
```

Here, the first marker is at `_1 1`, the second, which shows where the robot is facing, at `1 0`, and the third at `_1 _1`.

To turn the robot, you multiply a *rotation matrix* by this matrix.
This rotation matrix makes a quarter turn to the left:

```text
0 _1
1  0
```

## 1. Start without a turn

Define the monad `no_turn`.
Its argument `y` is a whole number.
It returns the identity matrix with `y` rows and `y` columns.

```j
   no_turn 2
1 0
0 1
```

## 2. Turn the robot

Define the dyad `turn_robot`, whose arguments are:

- `x`: a rotation matrix with 2 rows and 2 columns;
- `y`: the matrix with the markers.

It returns the matrix with the markers after the turn, which is the matrix product of `x` and `y`.

```j
   quarter=: 2 2 $ 0 _1 1 0
   robot=: 2 3 $ _1 1 _1 1 0 _1
   quarter turn_robot robot
_1 0  1
_1 1 _1
```

The robot was facing to the right, and now it is facing up.

## 3. Combine two movements

The robot can also be reflected in a mirror, and any two of these movements can be combined into one matrix.

Define the dyad `combine`, whose arguments are:

- `x`: the matrix for the *first* movement;
- `y`: the matrix for the *second* movement.

It returns a single matrix that has the same effect as the first movement and then the second.
The matrix for the second movement has to be on the left of the product.

```j
   quarter=: 2 2 $ 0 _1 1 0
   mirror=: 2 2 $ 1 0 0 _1
   quarter combine mirror
 0 _1
_1  0
```

## 4. Undo a movement

Define the dyad `undo`, whose arguments are:

- `x`: the matrix of a movement;
- `y`: the matrix with the markers *after* this movement.

It returns the matrix with the markers before the movement.

```j
   quarter=: 2 2 $ 0 _1 1 0
   quarter undo 2 3 $ _1 0 1 _1 1 _1
_1 1 _1
 1 0 _1
```

## 5. Reach a goal

The robot has two motors, and each of them moves it in one direction.
The columns of the *motor matrix* say how far each motor moves the robot in one second: to the right in the first row, and up in the second.

Define the dyad `motor_times`, whose arguments are:

- `x`: the motor matrix;
- `y`: the goal, a list of two numbers: how far the robot has to go to the right, and how far up.

It returns a list with the number of seconds that each motor has to run.

```j
   (2 2 $ 2 1 1 1) motor_times 10 7
3 4
```

The first motor moves the robot by `2 1` in each second, and the second by `1 1`.
After 3 and 4 seconds, the robot is at `10 7`.

## 6. Check the motors

If both motors move the robot along the same line, it cannot reach every goal.
In this case, the determinant of the motor matrix is `0`.

Define the monad `can_go_anywhere`.
Its argument `y` is a motor matrix.
It returns `1` if its determinant is not `0`, and `0` otherwise.

```j
   can_go_anywhere 2 2 $ 2 1 1 1
1
   can_go_anywhere 2 2 $ 1 2 2 4
0
```

## 7. Check the shape

A turn must not change the shape of the robot.
This is the case if the matrix of the turn, multiplied by its own transpose, gives the identity matrix.

Define the monad `keeps_shape`.
Its argument `y` is a matrix with 2 rows and 2 columns.
It returns `1` if the matrix keeps the shape of the robot, and `0` otherwise.

```j
   keeps_shape 2 2 $ 0 _1 1 0
1
   keeps_shape 2 2 $ 2 0 0 2
0
```
