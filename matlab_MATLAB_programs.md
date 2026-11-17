# MATLAB Programs

We have learned how to write scipts and user-defined functions. Now, we are going to learn how to systematically write the programs. 

## More types of User-defined functions

There are three main categories of functions:
1. Functions that calculate and return on value $\R^n \to \R$
2. Functions that calculate and return more than one value $\R^n \to \R^m$
3. Functions that just accomplish a task, such as printing, without returning any values.

Regardless of what kind of function it is, all functions must be defined, and all function definitions consist of the header and the body. In general, any function in MATLAB consists of the following:
- `header`: 
  - reserved word `function`.
  - if the function returns values, the names of the output arguments, followd by the assignment operator `=`.
  - the name of the function
  - the input arguments in parentheses, if there are any(separated by commas if there is more than one).
- A block comment that describes what the function does
- The `body` of the function
- `end` at the end of the function

### Functions that return more than one value

For function with multiple outputs, we need to specify the outputs in the header:
```MATLAB
function [output1, output2 ...] = functionname(input_arguments)
    body
end
```
The outputs must be put in `[]` and separated by `,`. And, when we call the function, we also need to use multiple vaiable to receive the results. For example, this is a function for calculating the area and circumference of circle with a given radius:
```MATLAB
function [area, circ] = areacirc(radius)
    area = pi * radius^2;
    circ = 2 * pi * radius;
end
```
```MATLAB
>> [area, circ] = areacirc(3)
area =
   28.2743
circ =
   18.8496
```
If we only use one variable, only the first output is received:
```MATLAB
>> areacirc(3)
ans =
   28.2743
```

### Functions that return values verses printing

Functions in MATLAB do not always be used to calculate something, they can also be used to print, plot or save a file. 

If a function just prints a value, rather than returning it, the value cannot be used later in other calculations. The general syntax is:
```MATLAB
function functionname(input)
    action
end
```
For instance, the following function jst prints the circumference of a circle:
```MATLAB
function print_circ(radius)
    disp(2 * pi * radius)
end
```
```MATLAB
>> print_circ(4)
   25.1327
```
If we try to assign the value to some variable:
```MATLAB
>> circ = print_circ(4)
Error using print_circ
Too many output arguments. 
```

### Passing Arguments to Functions

In all functions presented thus far, at least one argument was passed in the function call to be the values of the corresponding input arguments in the function header. The *call-by-value* method is the term for this method of passing the values of the arguments to the input arguments in the functions.

We can even not enter any input to the function. For example:
```MATLAB
function printrand()
    % printrand prints one random number
    fprintf('The random # is %.2f\n',rand)
end
```
```MATLAB
>> printrand
The random # is 0.08
```

Or, a function can have outputs without output:
```MATLAB
function outstr = stringoutput()
    outstr = input('Enter the string here: ', 's');
end
```
```MATLAB
>> stringoutput
Enter the string here: adb
ans =
    'adb'
```

**Example:** We can show the time by `datetime()` function. `datatime()` is used to transform the format of a string to time.
```MATLAB
function currenttime()
    now_time = datetime('now', 'Format', 'HH:mm');
    fprintf('Current time is %s\n', now_time);
end
```
```MATLAB
>> print_circ
Current time is 17:56
```


## MATLAB Program Organization

After learning how to write functions and scripts, we should know how to manage the structure of programs.

### Modular Programs

A modular program is a program in which the solution is broken down into modules, and each is implemented as function. The script that calls these function is typically called the **main program**.

We take calculating the area of a circle as an example. The workflow to do this is:
1. Get the input: radius
2. Calculate the area
3. Display the results

In a modular program, there would be one main script that calls three separate functions to accomplish these tasks:
1. A function to prompt the user and read in the radius
2. A function to calculate and return the area of the circle
3. A function to display the results

Assuming that each is stored in a separate code file, there would be four separate code files altogether for this program; one script file and three functoin code files:
```MATLAB
% This is the main script to calculate the area of a circle
% It calls 3 functions to accomplish this

radius = readradius;
area = calcarea(radius);
printarea(radius, area)
```
```MATLAB
function radius = readradius
% readradius prompts the user and reads the radius
% Ignores error-checking for now for simplicity
% Format: readradius or readradius()

disp('When prompted, please enter the radius in inches.')
radius = input('Enter the radius: ');

end
```
```MATLAB
function area = calcarea(radius)
% calcarea returns the area of a circle
% Format: calcarea(radius)

area = pi * radius^2 ;

end
```
```MATLAB
function printarea(radius, area)
% printarea prints the radius and area
% Format: printarea(radius, area)

fprintf('For a circle with a radius of %.2f inches,\n',radius)
fprintf('the area is %.2f inches squared.\n',area)

end
```
And then we execute:
```MATLAB
>> calcandprintarea
When prompted, please enter the radius in inches.
Enter the radius: 4
For a circle with a radius of 4.00 inches,
the area is 50.27 inches squared.
```

### Local Functions

It is possible to have more than one function in a given file, where the functions apart form thr first one are called the **local functions**. These functions can only be called by other functions in the same script. We take calculating the area of rectangle as an example:
```MATLAB
% An example of local functions in program

function printrectarea(len, wid)
    area = calcrectarea(len,wid); 
    fprintf('Length: %d, Width: %d, Area: %d\n', len, wid, area);
end

function area = calcrectarea(len, wid)
    area = len * wid;
end
```
```MATLAB
>> printrectarea(2, 6)
Length: 2, Width: 6, Area: 12
```

By the way, we can see the blcok comment of a local function by: `help function>local_function`

We cap simplify the previous program of calculating area of circle by:
```MATLAB
% main script
radius = readradius();
area = calcarea(radius);
printarea(radius, area);

% local functions
function radius = readradius
    disp('When prompted, please enter the radius in inches.')
    radius = input('Enter the radius: ');
end

function area = calcarea(radius)
    area = pi * radius^2;
end

function printarea(rad, area)
    fprintf('For a circle with a radius of %.2f inches,\n', rad)
    fprintf('the area is %.2f inches squared.\n', area)
end
```
and note that there are no main function, since it should be on the beginning.


## Variable Scope

The *scope* of any variable is the workspace in which it is valid. The workspace created in the command window is called the *base workspace*. It decides that which scripts are allowd to access the variables.

As seen, if a variable is defined in any function, it is a *local variable* to that function, whcih means that it is only known and used within the function. The local variables would not be added to the base workspace. Convesely, variables that are defined in the Command Window cannot be used in a function(unless passed as arguments to the function). 

However, scripts do interact with the vaiables that are defined in the Command Window. 

To prevent the scripts mis-use the vaiables in base workspace, most of the progremmers add `clearvars` at the beginning of scripts.

### Persistent Variables

The local variables are stored in the workspace of functions, which is allocated and used while the function is executing, and cleared when the function stops executing.

Persistent variables are those not cleared and retain the former value after the functions stop executing. We use `persistent var` to declare a persistent variable `var`, and the initial value of all persistent variables is an empty matrix `[]`. For example:
```MATLAB
function pers_func2
    persistent count
    if isempty(count)    % count is empty initially
        count = 0;      % Initializaton
    end
    count = count + 1;
    fprintf('Function called %d time(s).\n', count);
end
```
```MATLAB
>> pers_func2
Function called 1 time(s).
>> pers_func2
Function called 2 time(s).
>> pers_func2
Function called 3 time(s).
>> pers_func2
Function called 4 time(s).
>> pers_func2
Function called 5 time(s).
```
After first print `count`(execute `pers_count`), it does not be cleared. In other word, a persistent variable is remembered while executing functions in multiple times.

To clear the persistent variables(reset) in the function `func`, we can use `clear func`.

Persistent variables is useful when we want to count the number of iterations, or caching. 

In contrast, we have:
```MATLAB
function func1
    count = 0;      % count is assinged 0 everytime
    count = count + 1;
    fprintf('The value of count is %d\n',count)
end
```
The variable `count` is cleared whenever `func1` finishes execution.


## Debugging Techniques

Any error in a computer program is called a *bug*. The process of finding errors in a program, and correcting them, is called *debugging*.

### Types of Errors

There are several different kinds of errors that can occur in a program:
- *syntax errors*: the mistakes in using the language, such as misspelling. For simple errors, MATLAB itself will flag syntax errors and give an error message.
- *routine errors*: the errors found when a script or funtion is executing, such as divide by zero.
- *logical errors*: the mistake in reasoning by the programmer instead of the programming language.

### Tracing

Many times, when a program has loops and/or selection statements and is not running properly, it is useful in the debugging process to know exactly which statements have been executed. 

For instance, the following is a function that attempts to display "in middle of range" if the argument passed to it is in the given range, and "out of range" otherwise:
```MATLAB
function test(x)
if 3 < x < 6
    disp('In middle of range')
else
    disp('Out of range')
end
```
```MATLAB
>> test
Not enough input arguments.

Error in test (line 4)
if 3 < x < 6
       ^
```
This is beacuse MATLAB read from left to right, and its logic is: `(3 < x) < 6`, so it actually compare the boolean value of `3 < x` and `6`. 

One way of following the flow of the program, or tracing it, is to use `echo` function, which is a toggle displaying every statement as it is executed as well as results from the code. For a function `func`, `echo` is used by `>> echo func on/off`. `on` shows every step in tracing, and `off` only shows the result:
```MATLAB
>> echo func.m on
>> func2(2)
% Trying persistent variables

function func2(x)
if 3 < x < 6
    disp('In middle of range')
In middle of range
end
end
```
we can see that `if` statement is executed.

### Editor/Debugger

MATLAB has many useful functions for debugging, and debugging can also be done through its Editor, which is more properly called the Editor/Debugger. 

Typing `help debug` at the prompt in the Command Window will show some of the debugging functions.

*Breakpoints* in a file are used to stop the execution so that we can examine the functions. To set a breakpoint at the `k`-th line of function `func`, we use `dbstop` keyword by `dbstop func k`:
```MATLAB
>> dbstop func k
```
and then you will enter the debug mode. Then, the prompt changes to `K>>`
```MATLAB
>> dbstop pers_func2 4
>> pers_func2(4)
4   if 3 < x < 6
K>> 
```
You can now debug interactively. If there are any error, editor shows it with a red symbol. At the 4-th line:
```MATLAB
>> dbstop func2 4
>> func2(3)
4   if 3 < x < 6
K>> x
x =
     3
K>> 3 < x
ans =
  logical
   0
```
then, `dbstep` is to step to the next line. If you set multiple breakpoints, you can use `dbcont` to move to the next breakpoint. `dbquit` is to quit the debug mode.

### Function Stubs

Another common debugging technique that is used when there is a script main program that calls many functions is to use function stubs. A function stub is a place holder, used so that the script will work even though that particular function has not been written yet. 

It is similar that to prove a theorem, we can first state the lemma to be proven, and then prove them step by step.

For a program with a main script with some fucntions, we can first substituting some fixed value to the input of functions, and then try to execute the main script to see whether the whole structure is valid. It is much easier to write a working program using this method than to attempt to write everything at once. 

## Live Scripts, Code Cells, and Publishing Code

*Live script* is a new type of script introduced in R2016a. Live scripts are much more dynamic than a simple script. It can embed equations, images, and hyperlinks in addition to formatted script. It is like "Jupyter Notebook".

The extension of live scripts is `.mlx`. 

You can create a new live script by either click `New Live Script` in MATLAB or creating a new document of ext `.mlx`. 

![Interface of live script](pictures/live_script.png)

This is the interface of live script in R2026a. You can switch the modes by `LIVE EDITOR - Text` and `Code`. Text mode is to show the text contents, where Markdown and LaTeX are supported; Code mode is to write MATLAB code normally. 

To run a live script, we can click the green button `Run All` which execute the whole script, or we can also click `Run Section` or `Ctrl + Enter` to execute the current block.

To use LaTeX in text mode, you need to first type `$`, then type your desired content, and type `$` again to genereate the formatted appearance.

![Trying](pictures/live_script_trying.png)

[untitle.mlx](matlab_scripts/live_scripts/untitled.mlx)

