# Loop Statements and Vectorizing Code

Loop statements are very useful for handling repeated works. There are two basic kinds of loops in prgramming: *counted loops* and *conditional loops*. Meanwhile, we can also loop with vectors or matrix, which is called *vectorized code*.

## `for` Loop

`for` loop is used when it is necessary to repeat statement in a script or function, and when it is known ahead of time how many times the statement will be repeated(*iterate*).

The general syntax of `for` loop is:
```MATLAB
for loopvar = range
    action
end
```
where `loopvar` is the loop variable, and `range` is the range of values through which the loop variable is to iterate. `range` can be express by `n:k:m`, which means from `n` to `m` with length `k`.(`n:m` means the step length is `1`). For example, we print a column of numbers from $1$ to $7$:
```MATLAB
>> for k = 1:7
fprintf("%d\n", k)
end
1
2
3
4
5
6
7
```
Remark: It is highly not recommended to use `i` or `j` to be the loop variables, as they are built-in constants of imaginary numbers.

### `for` loops that do not use the loop variables

If you do not involve the loop variable in `action`, then the variable is just a counter. For example:
```MATLAB
>> for k = 1:4
fprintf("abc\n")
end
abc
abc
abc
abc
```

### Input in a `for` loop

We can add `input()` into a `for` loop and print by the inputs(so called *echo-printing*). For example:
```MATLAB
% A script for trying echo-printing of `for` loops

for k = 1:5
    inp = input("Enter a number: ");
    fprintf("The %d-th numebr is: %.2f\n", k, inp)
end
```
```MATLAB
>> for_loop_echo_printing
Enter a number: 4
The 1-th numebr is: 4.00
Enter a number: 5
The 2-th numebr is: 5.00
Enter a number: 1
The 3-th numebr is: 1.00
Enter a number: 10
The 4-th numebr is: 10.00
Enter a number: 6
The 5-th numebr is: 6.00
```

### Finding Sums and Products

A very common appliation of `for` loops is to calculate sums and products. To do so, we need to add each value to a running sum, which keeps be added by new values. First, the sum has to be initialized to a certain value(usually $0$). Then, we add the new values to it.

This is an example of randomly generating a vector of length $10$ and adding them up:
```MATLAB
% A script for trying calculating sums and products by `for` loops
vec = randi([1, 10], 1, 10);
sum = 0;
for k = 1:10
    sum = sum + vec(k) ;
    fprintf('The %d number is: %d\n', k, vec(k));
end
fprintf('The sum is: %d\n', sum)
```
```MATLAB
>> for_loop_sum_products
The 1 number is: 9
The 2 number is: 7
The 3 number is: 4
The 4 number is: 6
The 5 number is: 5
The 6 number is: 1
The 7 number is: 3
The 8 number is: 2
The 9 number is: 2
The 10 number is: 3
The sum is: 42
```

This is an example of entering a random length of inputs and adding them up:
```MATLAB
% A script for trying calculating sums and products by `for` loops
n = randi([1, 10]);
sum = 0;
fprintf('You need to enter %d numbers.\n', n)
for k = 1:n
    num = input('Enter the number: ');
    sum = sum + num ;
end
fprintf('The sum is: %d\n', sum)
```
```MATLAB
>> for_loop_sum_products
You need to enter 5 numbers.
Enter the number: 3
Enter the number: 7
Enter the number: 9
Enter the number: 13
Enter the number: 6
The sum is: 38
```

One more example:
```MATLAB
% A script for trying calculating sums and products by `for` loops
sum = 0;
for k = 1:100
    sum = sum + 0.5.^k ;
end
fprintf('The sum is: %f\n', sum)
```
```MATLAB
>> for_loop_sum_products
The sum is: 1.000000
```

### Preallocating Vectors

We can store each input by first creating an empty vector, and then put each value into that:
```MATLAB
% A script for trying echo-printing of `for` loops

vec = [];

for k = 1:5
    inp = input("Enter a number: ");
    fprintf("The %d-th numebr is: %.2f\n", k, inp)
    vec(k) = inp;
end

disp(vec)
```
```MATLAB
>> for_loop_echo_printing
Enter a number: 4
The 1-th numebr is: 4.00
Enter a number: 5
The 2-th numebr is: 5.00
Enter a number: 6
The 3-th numebr is: 6.00
Enter a number: 2
The 4-th numebr is: 2.00
Enter a number: 3
The 5-th numebr is: 3.00
     4     5     6     2     3
```

However, this method is inefficient for the computers. A better method, if the length of the vector is known, is to preallocate the vector to the correct size and then change the value of each element. One common method is to use `zeros()` function to create a correct vector with desired length:
```MATLAB

n = randi([2 5]);
numvec = zeros(1, n);
for iv = 1:n
    inputnum = input('Enter a number: ');
    numvec(iv) = inputnum; 
end
fprintf('The vector is: \n')
disp(numvec)
```
```MATLAB
Enter a number: 3
Enter a number: 5
Enter a number: 7
The vector is: 
     3     5     7
```
It is very important to notice that the loop variable is used as the index into the vector.


### `subplot`

A function that is very useful with all types of plots is *subplot*, which creates a matrix of plots in the current Figure Window. 

General syntax: `subplot(r, c, n)`, where `r` and `c` are the dimensions of the matrix and `n` is the number of the particular plot within this matrix(the `n`-th plot). The plots are numbered rowwise starting in the upper left corner. `subplot(r, c, n)` creates $r \times c$ subplots in the Figure Window.

We can control which subplot to plot by
```MATLAB
subplot(r, c, n)
plot(...)
```
which plots a graph at the `n`-th subplot.

We can create a subplot in a `for` loop so the loop variable can iterate through the intergers `1` through `n`.

For example:
```MATLAB
for i = 1:2
    x = linspace(0, 2*pi, 8.^i);  % Create a vector from 0 to 2 pi, with 8^i sections
    y = sin(x);
    subplot(1, 2, i) % plot at the i-th subplot 
    plot(x, y, 'Color', 'r', 'LineStyle','-')
end
```
![Example for subplot](pictures/plot_subplot.png)

## Nested `for` loop

We can definitely nest the `for` loops:
```MATLAB
for loopvar_1 = range_1
    action_1
    for loopvar_2 = range_2
        action_2
    end
end
```
The outer loops execute whenever each inner loop finishes.

For example, we can print a matrix of star `*`:
```MATLAB
% Trying nested loops

column = input('Enter the number of columns: ');
row = input('Enter the number of rows:' );

for c = 1:column
    for r = 1:row
        fprintf('*')
    end
    fprintf('\n')
end
```
```MATLAB
>> for_nested_loops
Enter the number of columns: 5
Enter the number of rows:9
*********
*********
*********
*********
*********
```
Multiplication table:
```MATLAB
outmat = zeros(9, 9);
for m = 1:9
    for n = 1:9
        outmat(m, n) = m * n;
    end
end
disp(outmat)
```
```MATLAB
>> for_nested_loops
     1     2     3     4     5     6     7     8     9
     2     4     6     8    10    12    14    16    18
     3     6     9    12    15    18    21    24    27
     4     8    12    16    20    24    28    32    36
     5    10    15    20    25    30    35    40    45
     6    12    18    24    30    36    42    48    54
     7    14    21    28    35    42    49    56    63
     8    16    24    32    40    48    56    64    72
     9    18    27    36    45    54    63    72    81
```

Similarly, we can combine `for` loops and `if` statements. The following example is to add up all positive elements in a matrix:
```MATLAB
c = input('Enter the number of columns:');
r = input('Enter the number of rows:');
mat = randi([-10, 10], c, r)
sum = 0;
for m = 1:c
    for n = 1:r
        if mat(m, n) > 0 
            sum = sum + mat(m ,n);
        end
    end
end
fprintf('The sum is: %d\n', sum)
```
```MATLAB
>> for_nested_loops
Enter the number of columns:5
Enter the number of rows:6

mat = 5×6
      5      5      3      0      0      7
      3     -7      6     -1      7      1
     -1      4     -9     -1      6     -3
      1     -7      9     -4      3      9
     -4     -3      6      0     -3      8

The sum is: 83
```


## while loops

The `while` statement is used as the conditional loop, which repeats an action while the condition is satisfied. The general syntax is:
```MATLAB
while condition
    actoin
end
```
`action` is executed as long as `condition` is true.

If condition never become false, an infinite loop is generate. We can click `Ctrl + C` to exit the loop.

A classical example of `while` loop is to find the `n` such that `n!` is the first factorial greater than a given number:
```MATLAB
num = 10000;
n = 1;
fac = 1;

while fac < num
    n = n + 1;
    fac = fac * n;
end
fprintf('The first integer n such that n! >= %d is %d. Its value is %d.\n', num, n, fac)
```
```MATLAB
>> while_trying
The first integer n such that n! >= 10000 is 8. Its value is 40320.
```

Remark: MATLAB has a built-in function for factorial `factorial(n)`.

Note that we can of course use `while` to deal with file. After `load xxx.dat`, `action` can involve something about `xxx`.

### Example: Newton's Method

If calculus, Newton's Method is to numerically find the zeros of a function, by iteration with a given initial value $x_0$ and level of tolerance:
$$x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}$$
In MATLAB:
```MATLAB
x = 1.0;        % Initial Value
tolerance = 1e-6; % Tolerance
diff = 1;       % An arbitrary error greater than tolerance

while diff > tolerance
    x_new = x - (x^2 - 2) / (2*x); % Newton's Method
    diff = abs(x_new - x);         % The error
    x = x_new;                     % Updating x
end

fprintf('sqrt(2) is approxiamtely equal to %.10f\n', x);
```
```MATLAB
>> while_trying
sqrt(2) is approxiamtely equal to 1.4142135624
```

### Multiple Conditions in `while` loops

We can use the logical expressions to set a multiple conditions. Such as `while x > 0 && x <= 100`, which means excuting action if `x > 0` and `x <= 100`. 

### Input in a `while` loop

We can also use `while` loops to process input from the user as long as the user is entering data in a correct format, which make a programme interactive.

The following example repeats the process of prompting users, reading in a positive number and echo-printing it, as long as the user correctly enters positive numbers:
```MATLAB
inp = input('Enter a positive number: ');

while inp > 0
    fprintf('The number entered is: %d\n', inp)
    inp = input('Enter a positive number: ');
end

fprintf('%d is not positive.\n', inp)
```
```MATLAB
>> while_trying
Enter a positive number: 4
The number entered is: 4
Enter a positive number: 5
The number entered is: 5
Enter a positive number: 8
The number entered is: 8
Enter a positive number: -3
-3 is not positive.
```

One can explore different cases of entering inputs.

We can store the input entered by first creating an empty vector, and then append new element in `action`.

### Counting in a `while` loop

We can count how many iteration of `action` are executed by setting a counter variable:
```MATLAB
counter = 0; 
inputnum = input('Enter a positive number: ');
while inputnum >= 0
    fprintf('You entered a %d.\n\n', inputnum);
    counter = counter + 1;
    inputnum = input('Enter a positive number: ');
end
fprintf('Thanks, you entered %d positive numbers.\n', counter);
```

### Error-checking User Input in a `while` loop

Error-checking is important since we cannot assume the users always enter the correct input. For example, the following prompts user to enter a positive number, and loops to print an error message and repeat the prompt until the user finally enters a positive number
```MATLAB
inputnum = input('Enter a positive number: ');
while inputnum < 0
    inputnum = input('Invalid! Enter a positive number: ');
end
```

## Loops with vectors and matrices; Vectorizing

In most programming languages when perfoming an operation on a vector, a `for` loop is used to loop through the entire vector, using the loop variable as the index into the vector. However, we do not do like this in MATLAB since MATLAB provides a brunch of built-in function(based on C language).

Suppose we have a vector `vec`, the indices range from `1` to the length of the vector. In other languages, to get a new vector that each elements is some relation to that of `vec`, let's say 3 times of `vec`, we need to loop through all elements(we can still do so in MATLAB):
```MATLAB
vec = randi([-10,10], 1, 5);
vec2 = [];
for i = 1:length(vec)
    vec2(i) = 3 * vec(i);
end 
fprintf('The original vector is:')
disp(vec)
fprintf('The new vector is:')
disp(vec2)
```
```MATLAB
>> for_trying
The original vector is    -8    -5     1    10    10

The new vector is   -24   -15     3    30    30
```
But, we can directly let the new vector to be the multiples of the original one by vector multiplication:
```MATLAB
>> vec 
vec = 1×5
     -8     -5     1     10     10
>> vec2 = 3 * vec
vec2 = 1×5
     -24     -15     3     30     30
```

Similar for matrices.

### Vectorizing Loops with Selection Statements

Given a matrix, if we want to get a matrix that each element is the sign of the original matrix, we can use `for` loops with selection statements:
```MATLAB
function outmat = signum(mat)
% signum imitates the sign function
% Format: signum(matrix)
[r, c] = size(mat);
    for i = 1:r
        for j = 1:c
            if mat(i,j) > 0
                outmat(i,j) = 1;
            elseif mat(i,j) == 0
                outmat(i,j) = 0;
            else
                outmat(i,j) = -1
            end
        end
    end
end
```
But in fact, we can directly use the built-in function `sign()`:
```MATLAB
>> mat = randi([-10,10], 2, 4)
mat = 2×4
     -7     10      6     -2
     10      0     -8      9
>> mat1_sign = sign(mat)
mat1_sign = 2×4
     -1     1      1     -1
      1     0     -1      1
```
Vertorizing is exactly using these functions to replace the redundent loops.

Similarly, we can use `min()` and `max()` functions to find the minimum and maximum element, instead of using loops.

Remark: We can also get the index of the minimum and maximun elements by assigning `max()` to two variables, since `max()` and `min()` actually have two output parameters:
```MATLAB
v = [3, 9, 2, 7, 5];
[val, idx] = max(v)
```
where `val` is the value of `max(v)` and `idx` is the index of `max(v)`.

### Timing

MATLAB has built-in functions that determine how long it takes code to exe-
cute. One set of related functions is `tic` and `toc`. `tic` turns a timer on and then `toc` evaluates the timer adn prints the result. For example
```MATLAB
tic
x_inp = randi([-6, 6], 1, 10000);
y = sin(x_inp);
y_max = 0;
for i = 1:length(y)
    if y(i) >= y_max
        y_max = y(i);
    end
end
toc
fprintf('The maximum value is: %f\n', y_max)
```
```MATLAB
>> for_trying
Elapsed time is 0.009192 seconds.
The maximum value is: 0.958924
```
which means the nested `for-if` loop use 0.009192 seconds to finish.

```MATLAB
tic
x_inp = randi([-6, 6], 10000, 10000);
y = sin(x_inp);
y_max = 0;
[m, n] = size(y);
for i = 1:m
    for j = 1:n
        if y(i, j) >= y_max
            y_max = y(i);
        end
    end
end
toc
fprintf('The maximum value is: %f\n', y_max)
```
```MATLAB
>> for_trying
Elapsed time is 2.636197 seconds.
The maximum value is: 0.756802
```

One can try to see the time of looping and vertorizing.