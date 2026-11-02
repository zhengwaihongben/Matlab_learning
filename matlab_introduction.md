# Introduction to MATLAB


## Getting Start

After starting MATLAB, you will see:
- `Command Window`: The part that we interact with MATLAB. You see `>>` in the `Command Window`, which called the *prompt*. 
- `Workspace`: The part storing established objects, such as variables, functions, and results. We can invoke them while we need.

One more function is that *Copilot* is added in R2026 so that we can work with AI. It can be opened by `Ctrl + Shift + P`

`Command Window` is similar to `cmd`. You can type `pwd` to inspect the current path, or `cd ...` to change the path.


## Variables and Assignment Statements

### Defining Variables

We can assign a variable by *assignment statement*, which is of the form:
```MATLAB
name = expression
```
For example:
```MATLAB
>> a = 2
```
where `=` is the assignment operator instead of equality. We can also compute an expression and MATLAB automatically assign this value to the variable called `ans`
```MATLAB
>> 1+1
ans =
     2
```
To change a variable, another assignment statement can be used, which assigns the value of a different expression to it. And, the value of variables can be changed iteratively(incrementing):
```MATLAB
>> a = 2

>> a = a + 2

a = 

     4
```

### Variable Names

There are some rule of naming variables:
- Must start with letters
- Strictly distinguish between uppercase and lowercase letters
- No spaces allowed
- Keywords of MATLAB are preserved

In addition, it is suggested that the variable names should always to mnemonic, which means that they should make some sense.

MATLAB provides some commands to manage the variables:
- `who`: shows variables that have been defined in this Command Window
- `whos`: shows the detail of the variables that have been defined in this Command Window. ANd, `whos name` shows particularly the detail of `name`
- `clearvars`: clears out all variables so they no longer exist
- `clearvars name`: clears out a particular variable `name`
- `clear`: clears out variables and functions defined.

### Types

In MATLAB, every objects has a *type*, and a type with its operations form a *class*. To see the type of an object, we can use the function `class()`:
```MATLAB
>> class (2)

ans =

    'double'

>> c = "LBJ"
>> class (c)

ans = 

     'string'

```

- **Numbers**
  
  For the float or real numbers, the basic types to store them are: `double` and `single`, where `double` is the float of 8 bytes. And, the default type of all floats is `double`. There are also some integers types: `int8`, `int16`, `int32` and `int64`, to store the integers of particular bits.

- **Characters** and **String**

  `char` is for single characters such as `'x'`, and it must be quoted by `''`. 

  `string` is for strings such as `"math"`, and it must be quoted by `""`

- **Boolean**

  The type `logical` is used to store the boolean values `true` and `false`.


## Numerical Expressions

Expressions can be created using values, variables that have already been created, operators, built-in functions, and parentheses.
```MATLAB
>> 2 * 10 - 3
ans = 
     17
```

### `format` command and Ellipsis

The default decimals in MATLAB is 4, but when we compute some long decimals, the kernel of MATLAB would not just compute in the decimals shown.

The format command can be used to specify the output format of expressions. `format long` changes the format to 15 decimal places and `format short` changes the format back to 4 decimals places.
```MATLAB
>> format long
>> sin (3.14)

ans =

     0.001592652916487
```
Meanwhile, `format` can also adjust the spacing between the MATLAB commands and expressions. It can either be *loose* and *compact*:
```MATLAB
>> format compact
>> sin (3.14)
ans = 
     0.001592652916487
```
If an expression is quite long, we can use ellipsis  `...` and hit `Enter` to continue typing on the next line
```MATLAB
>> 1 + 2 + 3 + 4 ...
+ 5 + 6
ans =
     21
```
If you want to exit the mode, you can hit `Ctrl + C`.

### Operators

There are in general two kinds of operators: unary operators, which operate on a single value, and binary operators, which operate on two values.
```
+ addition
- subtraction, negation
* multiplication
/ division
^ exponentiation
```
Moreover, the scientific notation of numbers is expressed by:
```
nek
```
for $n, k \in \R$. 

**Operators Precedences**

The default order of computation is from left to right, while some operators have precedence over others, where the kernel of MATLAB first handles them within computation. 

From highest to lowest, the precedence are:
```
( ) parentheses
^ exponentiation
- negation
*, / multiplication and division
+, - addition and subtraction
```

### Built-in Functions

There are many built-in functions in MATLAB. 

**`help` command**

`help` command can be used to identify MATLAB functions, and also a brief explanation of how to use them.
1. Examining functions: `help sin` shows the definition and usage of `sin` function
2. Topics: to see a list of the functions contained within a particular help topic, we can type `help name_of_topic`, such as `help elfun` shows the list of all elementary math functions.
3. Directly type `help`, which shows all built-in tools and topics of MATLAB

**Calling Functions**

To call a function of name `name`, we type `name(s)` where `s` is the parameter of the function, and most functions then return the correspnding value. For instance:
```MATLAB
>> abs(-5)
ans =
     5
>> cos (1.17)
ans =
   0.390151684308230
```

### Constant

`Constants` are values that are known ahead of time and cannot possibly change. The following are some built-in constants:
```
pi 3.14159...
i \sqrt{-1}
inf \infty
e exp(1)
true logical(1)
```
Note that there is no a certain name for $e$.

### Random Numbers

The commands to generate a random numeber.
1. `rand`: return a random number in the open interval $(0,1)$
2. `randn`: return a random number based on Normal Distribution. In advanced, if you want to generate random numbers by Normal Distribution with mean `mu` and variance `sigma`$^2$, type `mu + sigma * randn`
3. `randi([imin, imax])`: returns a random integer in the inclusive range from `imin` to `imax`
  ```MATLAB
  >> randi([1,10])
  ans =
       2
  >> randi((1,10))
  randi((1,10))
       ↑
  Error: Unexpected ',' in parentheses. When creating a matrix, use square brackets [].

  ```

However, random number generators or functions are basically an inductive functions with great period, so they are not truly random. The process starts with one number, called *seed*. `rng` function is to specify the seed of a MATLAB programme:
1. `rng('default')`: set the seed by the default value when MATLAB is opened, usually $0$
2. `rng('shuffle')`: set the seed by the current time and date
3. `rng(n)` for `n` $\in \R$: A specific seed

### Characters and Strings

A character in MATLAB is represented by single quotes `'x'`, and a string is represented by double quotes `"and"`. Otherwise, MATLAB consider the word as a variable.

In fact, the characters in MATLAB are put in an order, which is so called character encoding. The most common character encoding is the American Standard Code for Information Interchange(ASCII), which has 128 characters. Each character corresponds to a number in ASCII code.

### Relational Expressions

Expressions that are conceptually either true or false are called relational expressions. The relational expressions have two values: `1`(True) and `2`(False). 

The relational expressions in MATLAB can be constructed by operators:
| Operator | Meaning |
|---|---|
|`>`| greater than |
|`<`| less than |
|`>=`| greater than or equals |
|`<=`| less than or equals |
|`==`| equality |
|`~=`| inequality |

Note that an equality is built by `==`, instead of `=` which is for assigning value.

We can inspect the logical value of the relational expressions by directly typing them:
```MATLAB
>> 0 > 1
ans = 
  logical
   0
```
`logical` means the type of result is *logical* instead of *double*. Moreover, MATLAB has built-in `true` and `false`:
```MATLAB
>> true

ans =
  logical
   1
```

MATLAB provides logical operators in order to construct new expressions:

|Logical Operators|Meaning|
|---|---|
| `\|\|` |or|
|`&&`|and|
|`~`|not|

By the definition of disjunction and conjunction, we can directly determine a certain value once the boolean value of the left term is determined. These kind of operators are called *short-circuit* operators.

Note that the characters `char` can also be compared by their ASCII codes:
```MATLAB
>> 'a'<'c'
ans =
  logical
   1
```

The exclusive or function is also provided, typed by `xor(e1, e1)`:
```MATLAB
>> xor(1>0, 'a'=='b')
ans =
  logical
   1
```

In addition, to evaluate the expressions of form `a < b < c`, we must seperate them into `a<b && b<c`.

## Type Ranges and TYpe Casting

The range of a type is the samllest and largest number that can be stored in the type and can be calculated.

For instance, `uint8` stores `2^8 = 256` from `0` to `255`. We can inspect the maximum and minimum value stored in a type by `intmin()` and `intmax()`:
```MATLAB
intmin("int16")
ans =
  int16
   -32768
```

We can change the type of an object to another one, which is known as *type casting*. It is directly be done by a function name with the type.
```MATLAB
>> int16(7)
ans =
  int16
   7
```
```MATLAB
>> x = 7
x =
     7
>> x = uint32(x)
x =
  uint32
   7
>> class(x)
ans =
    'uint32'
```

We can use the command `whos` to show the type of all established variables.
```MATLAB
>> whos
  Name      Size            Bytes  Class     Attributes

  ans       1x6                12  char                
  x         1x1                 4  uint32              
```

There is also a function `cast` that can cast a variable to a particular type. The syntax is that if we have variables `a` and `b`, we can use `b = cast(b, 'like', a)` to cast the type of `b` to that of `a`.

The numeric functions can also be used to convert a character to its ASCII code, with the type depends one the functions:
```MATLAB
>> a = double('c')
a =
    99
>> b = int16('c')
b =
  int16
   99
>> whos
  Name      Size            Bytes  Class     Attributes
  
  b         1x1                 2  int16               
  x         1x1                 4  uint32              
```

And conversely, we can use `char(x)` to return the charactor of ASCII code `x`:
```MATLAB
>> char(116)
ans =
    't'
```

Finally, we can operate charactors with numbers by the ASCII code of the charactors:
```MATLAB
>> 'M' + 10
ans =
    87
```

## Built-in Numerical Functions

Recall that we can find the information by `help`. There are some built-in numerical functions in MATLAB, which can be found by `help elfun`.

### Trigonometric Functions

For the trigonometric functions, the default unit of inputs is radians. If you want to use degree, you can add `d` afterward the functions, such as `sind`.
```MATLAB
>> sin (pi/2)
ans =
     1
>> sind (90)
ans =
     1
```
The radians and degrees can be converted by functions `deg2rad()` and `rad2deg()`.

### Rounding and Remainder

There are some rounding functions in MATLAB
- `fix(x)`: rounding to 0, e.g `fix(-9.2) = -9`
- `floor(x)`: rounding downward
- `ceil(x)`: rounding upward
- `round(x)`: general rounding, and `round(x, n)` round to `n` decimals

And there are two main function for getting remainders:
- `rem(a, b)`: the usual remainder 
- `mod(a, b)`: the module e.g. `mod(-13, 5) = 2` instead of -3

### Logrithmic and Exponential

- `log(x)`: the logrithmic function with base `e`
- `logn(x)`: base `n`
- `exp(x)`: `e^x`

