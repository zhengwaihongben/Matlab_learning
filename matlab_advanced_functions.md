# Advanced Functions

In this chapter several advanced features of functions and types of functions will be described. All of the  functions that we have seen so far have had a well-defined number of input and output arguments, but we will see that it is possible to have a variable number of arguments. Nested functions are also introduced. And so on.

## Variable numbers of arguments

The functions that we’ve written thus far have contained a fixed number of
input arguments and a fixed number of output arguments.

However, it is possible to have a variable number of arguments, both input and output arguments. 

### Variable Number of Input Arguments

If we do not know how many input arguments would be passed, we can use the built-in cell array `varargin` for the input of a function, which stores any number of input arguments:
```MATLAB
function output = functionname(varargin)
```
and within the function, the variables are called bu `varargin{i}` for `i=1, 2, ...`. The keyword `nargin` returns the number of input argements that were passed to the function.

```MATLAB
% Trying variable number of inputs

function output = var_function_trying(varargin)
    for i = 1:nargin
        fprintf('%d is the %d input.\n', varargin{i}, i)
    end
end
```
```MATLAB
>> var_function_trying(3, 656, 7)
3 is the 1 input.
656 is the 2 input.
7 is the 3 input.
```

### Variable Number of Output Arguments

A variable number of output argumnets can also be specified. Similarly, we need to use the cell array to do so. We use `varargout` in the output argument.
```MATLAB
function [varargout] = functionname(...)
```
and we can see the number of output arguments expected from the function by keyword `nargin`. 


## Nested Functions

The general format of a nested function is as follows:
```MATLAB
outer function header

    body of the outer function

    inner function header

        body of the inner function

    end

    more body of outer function

end
```

The scope of any variable is the workspace of the outermost function in which it is defined and used. That means that a variable defined in the outer function could be used in an inner function (without passing it).

For example, we calculate the volume of cylinders:
```MATLAB
% Trying Nested Functions
function volume = nested_function(height, radius)
    % Calculating the volume of a cylinder of a specific height and radius
    volume = base * height;
    function basearea = base
        basearea = pi * radius^2;
    end
end
```
```MATLAB
>> nested_function(3, 5)
ans =
  235.6194
```
Note that the inner functions do not require input arguments.


## Anonymous Functions and Function Handles

An anonymous function is a very simple, one-line function. The advantage of an anonymous function is that it does not have to be stored in a separate file. 

Anonymous functions can be created in the Command Window or in any script or user-defined function. The syxtax is:
```MATLAB
fnhandlevar = @ (input_arguments) functionbody;
```
where `@` is the function handle.

For instance:
```MATLAB
>> cirarea = @ (radius) pi * radius .^ 2
cirarea =
  function_handle with value:
    @(radius)pi*radius.^2
```
is for calculating the area of a circle. Then we can call it by `cirarea(input)`:
```MATLAB
>> cirarea(4)
ans =
   50.2655
```

Note that once an anonymous function is defined, it catch the existing variables in the workspace:
```MATLAB
>> a = 2
>> f = @ (x) a * x
>> f(3)
ans =
   6
>> a = 10
>> f(3)
```

We can also save the anonymous functions and call them next time: `save filename function`, `load filename`.


## Uses of Function Handles

Function handles can alos be created for functions other than anonymous functions, both built-in and user-defined functions. 

For instance, we can create a function handle for the built-in `factorial` function:
```MATLAB
>> facth = @factorial
```
and the `@` operator gets the handle of the functino, which is then stored in a variable `facth`:
```MATLAB
>> facth(5)
ans =
   120
```

Thus, we can pass the functions as variables.

### Function Functions

One reason for using function handles is to be able to pass functions to other functions, called *function functinos*. For example, this code passes a function and then plot a graph of the function:
```MATLAB
function function_functions(funh)
    x = -6:1:6;
    y = funh(x);
    plot(x, y, "LineStyle", "-")
    xlabel('x')
    ylabel('fn(x)')
end
```
```MATLAB
>> function_functions(@sin)
```
![Function functions](pictures/function_functions_example.png)
NOte that when the functions are passed as a variable, `@` is added before the function. 

`fplot()` function is a built-in function for plotting graph of a function with a given interval: `fplot(fnhandle, [xmin, xmax])`
```MATLAB
>> fplot(@cos, [-3, 3])
```
![fplot()](pictures/fplot.png)

Another built-in function function is `fzero`, which finds a zero of function near a specified value:
```MATLAB
>> fzero(@tan, 5)
ans =
    4.7124
```

### Timing Functions

The function `timeit()` can be used to time functions and is more robust than using `tic` and `toc`. The `timeit()` function takes one input argument, which is a function handle that does not require any input arguments. The time is returned in seconds.
```MATLAB
>> fh = @() prod(1:10000)
fh =
  function_handle with value:
    @()prod(1:10000)
>> timeit(fh)
ans =
   2.6331e-05
```
That means to calculate the sum from `1` to `10000`, MATLAB needs `2.6331e-05` secondes. 

`timeit()` function is more accurate than `tic` and `toc`, because `tic` and `toc` only run the program once and then record the time, while `timeit()` run the program a few times, and then compute a mean time. 

## Recursive Functions

*Recursion* is when something is defined in terms of itself. In programming, a recursive function is a function that calls itself. 

We take the factorial as an example:
```MATLAB
function facn = fact(n)
    % Factorial by recursion

    if n == 0
        facn = 1;
    else
        facn = n * fact(n - 1);
    end
end
```
```MATLAB
>> fact(5)
ans =
   120
```
Note that there must always be a base case to end the recursion, and the base case must be reached at some point.

Another example is to print the word inversely:
```MATLAB
function prtwords(sent)
    [word, rest] = strtok(sent);
    if ~isempty(rest)
        prtwords(rest); 
    end
    disp(word)
end
```
where `strtok()` function separate `char` into the first character and the rest by `' '`(in default).
```MATLAB
function prtwords(sent)
    [word, rest] = strtok(sent);
    if ~isempty(rest)
        prtwords(rest);
    end
    disp(word)
end
```
```MATLAB
>> prtwords('what is this')
this
is
what
```