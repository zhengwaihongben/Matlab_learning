# MATLAB Programming

In previous contents are about interactive functions of MATLAB. In most cases, we need a few steps to generate the desired result, where we have to group statements together in what is called a **computer program**. The simplest MATLAB program is **scripts**. 

## Algorithms

**Algorithm**: is the sequence of steps needed to solve a problem.

**Top-down design**: is an approach that breaking down a problem into separate steps and each step is further refined until the resulting steps are small enough to be manageable tasks.

A complete algorithm should consists of the three steps:
1. Get the inputs
2. Calculate the results
3. Display the results

For a completed algorithm, we can also add more programs to implement it. We can improve the way of giving inputs, exporting results, and so on.

## MATLAB scripts

A script is a sequence of MATLAB instructions that is stored in a file with an extension of `.m` and saved. The contents of a script can be displayed in the Com-
mand Window using the `type` command. The script can be executed or run by simply entering the name of the file.

### Managing MATLAB scripts

You can create a new script by either MATLAB application or commands.

**MATLAB**
1. Open *MATLAB*
2. Create: `HOME` $\to$ `New Script` 
3. Save: `Ctrl + S` or `Save` $\to$ Name it

To open and edit a MATLAB script in the application, you must change the current path to that of the script in the editor of MATLAB.

**VS code**

We take VS code as a simple example. A new script can be created directly by creating a new document end with `.m`.

**Name**

The name of scripte must begin with letters and only letters, numbers and `_` are allowed.

In the command window, we can use `type file_name` to inspect the content of a MATLAB script.

### Documentation

In MATLAB script, comments can be typed by `% ...`. And, if we want to comment a multiple lines, we can highlight the lines and then press `Ctrl + R`, and uncomment them by `Ctrl + T`.

The first comment at the beginning is sometimes called a *block comment*, which is usually used to describe the script. We can inspect the block comment of a script by typing
```MATLAB
>> help file_name
```
in the command window.

A longer comments, called *comment block* can be type by
```MATLAB
%{
    This 
    is a 
    comment 
    block
%}
```

In MATLAB script, all of the non-comment codes will be printed. If you do not want to show some codes, you can add `;` after the codes
```MATLAB
x = input('please enter a numebr: ');
```
If there is no `;`, `x = ...` is printed. For example, if we have a script `name`
```MATLAB
% This is a script
x = input('Please enter a real number: ')

y = exp(- (x^2)/2)

fprintf('y = %.3f \n', y)
```
and when we call the script 
```MATLAB
>> name
Please enter a real number: 3
x =
     3
y =
    0.011
y = 0.011 
```

## Input and Output

### Input Function

To make a script interactive, we could let the users input their desired variables by `input()`:
```MATLAB
x = input('prompt');
```
where `'prompt'` is the text shown with the input. The value input is assigned to `x`.
```MATLAB
>> x = input('trying: ')
trying: 5
x =
     5
```
If character or character vector input is desired, parameter `'s'` must be added to the `input()` function
```MATLAB
>> ch = input('trying2: ', 's')
trying2: j
ch =
    'j'
```
Note that for the characters, we do not need to type quotation `'`, otherwise MATLAB will treat it as a character. Moreover, if we input multiple letters to `input(, 's')`, the variable is a matrix of `char`:
```MATLAB
str =
    'ben'
>> class(str)
ans =
    'char'
>> str(2)
ans =
    'e'
```
We can use `string()` to transform the type to string.

If we just type a space, the result will be an empty array
```MATLAB
>> blank = input('blank: ')
blank: 
blank =
     []
```
But if blank spaces are entered before other characters, they are included in the variable:
```MATLAB
>> blank_before = input('blank spaces:', 's')
blank spaces:       char
blank_before =
    '       char'
>> length(blank_before)
ans =
    11
```
We can also enter a vector or a matrix by any valid syntax:
```MATLAB
>> v1 = input('vector1: ')
vector1: 2:2:10
v1 = 1×5
     2     4     6     8     10
```

### Output Statements: `disp` and `fprint`

Output statements display character arrays or strings and/or the results of expressions and can allow for formatting. 

The simplest output function is `disp()`, which only displays the result of an expression or a string or a character array without assigning any value to `ans`. And, `disp()` does not allow formatting.
```MATLAB
>> disp(v1)
     2     4     6     8    10
>> disp('Trying to use disp()')
Trying to use disp()
```
We can use it in a script to show a certain thing.

Formatted output can be printed to the screen using `fprintf()` function, which is typed by `fprintf('texts with placeholder', variable1, variable2, ...)`. *Placeholders* are the keywords used to specify the type of variables that is being printed: 
```MATLAB
>> x
x =
     5
>> fprintf('This is x: %d \n', x)
This is x: 5 
```
There are four useful placeholders:
1. `%d`: to specify integer
2. `%f`: to specify float
3. `%c`: to specify character
4. `%s`: to specify characters

The order of placeholders and that of the corresponding variables must be aligned. Note that if you just type a `%`, the kernel treats it as a comment. To display %, we need to type `%%`. 

`\n` is a special character called the newline character, which create a new line when being printed. Otherwise, the tensor `>>` will follow after the output.
```MATLAB
>> fprintf('no newline')
no newline>> 
>> fprintf('new line here \n this is the next line')
new line here 
 this is the next line>> 
```

The *field width* can also be included in the placeholders in `fprintf`, which specifies how many characters total are to be used in printing. For instance, `%4d` means a field width of 5 for printing an integer. If the field width is larger than the actual one of input, then the spaces will be filled before the texts. For `float` type, we can use `%m.nf` where $m,n \in \Z^+$ to specify that `m` is the field width and `n` is the decimal places. For `string`, we can use `%.ms` for $m \in \Z$ to print the first $m$ characters in the string.
```MATLAB
>> fprintf('double: %6d \nstr: %.2s', x, str)
double:      5 
str: be>> 
```
Note that for a vector or a array, if we want to print them consecutively, we need to add the placeholders as many as the size of the variable:
```MATLAB
>> fprintf('This is vector 1: %d %d %d %d %d\n', v1)
This is vector 1: 2 4 6 8 10
>> fprintf('%d\n',v1)
2
4
6
8
10
>> fprintf('This is vector 1: %d \n', v1)
This is vector 1: 2 
This is vector 1: 4 
This is vector 1: 6 
This is vector 1: 8 
This is vector 1: 10 
>> fprintf('This is vector 1: %d ', v1)
This is vector 1: 2 This is vector 1: 4 This is vector 1: 6 This is vector 1: 8 This is vector 1: 10 >> 

```
For the matrices, it is highly recommended to use `disp()` which sets the format automatically.
```MATLAB
>> m1 = randi([-10,10], 3, 4)
m1 = 3×4
      7      9     -5     10
      9      3      1     -7
     -8     -8     10     10
>> disp(m1)
     7     9    -5    10
     9     3     1    -7
    -8    -8    10    10
```
If we use the same way as vectors to print a matrix, they will not be printed as a martrix
```MATLAB
>> fprintf('%d', m1)
79-893-8-511010-710
>> fprintf('%d\n', m1)
7
9
-8
9
3
-8
-5
1
10
10
-7
10
```


## Scripts with input and output

So far, we are able to write an interactive script with input and corresponding output. We conclude that to write a script, we need a *block comment* to explain the scirpt briefly, some input functions `input()`, some functions and display the output explicitly by `fprintf()` or `disp()`.

This is a template of MATLAB script
```MATLAB
% Gaussian Function in MATLAB

disp('This is the Gassian function')

x = input('Please enter a real number: ');

y = exp(- x^2);

fprintf('The value of Gaussian function when x = %.3f is %.3f \n', x, y)
```
```
>> first
This is the Gassian function
Please enter a real number: 4
The value of Gaussian function when x = 4.000 is 0.000 
>> 
```

## Scripts to Produce and Customize Simple Plots

Now, we enter the part of graphing in MATLAB. 

We can use `help` to get some information about graph functions. `help graph2d` would display some two-dimensional graph functions, and `help graph3d` would display that of three-dimension.
```MATLAB
>> help graph2d
  Two dimensional graphs.
  
  Elementary X-Y graphs.
    plot      - Linear plot.
    loglog    - Log-log scale plot.
    semilogx  - Semi-log scale plot.
    semilogy  - Semi-log scale plot.
    polar     - Polar coordinate plot.
    plotyy    - Graphs with y tick labels on the left and right.
 
  Axis control.
    axis       - Control axis scaling and appearance.
    zoom       - Zoom in and out on a 2-D plot.
    grid       - Grid lines.
    box        - Axis box.
    rbbox      - Rubberband box.
    hold       - Hold current graph.
    axes       - Create axes in arbitrary positions.
    subplot    - Create axes in tiled positions.
 
  Graph annotation.
    plotedit  - Tools for editing and annotating plots.
    title     - Graph title.
    xlabel    - X-axis label.
    ylabel    - Y-axis label. 
    texlabel  - Produces the TeX format from a character string.
    text      - Text annotation.
    gtext     - Place text with mouse.
 
  Hardcopy and printing.
    print      - Print graph or Simulink system; or save graph to MATLAB file.
    printopt   - Printer defaults.
    orient     - Set paper orientation. 
 
  See also graph3d, specgraph.
```

### The Plot Function

The simplest one is `plot` function. 

We take ploting a point $(x, y)$ as an example. The complete syntax of `plot()` is
```MATLAB
plot(x, y, 'attribute1', 'value1', 'attribute2', 'value2', ...)
```
The attributes are the customized features of the points, and each attribute has a corresponding value. We will conclude the attributes later.

**Plotting Points**

We begin from a simple target. If we want to plot a single point $(x, y)$, we can simply type
```MATLAB
plot(3, 4, 'Marker', '.', 'MarkerSize', 12)
```
where `'.'` and `'r'` indicates that the point is marked in dot and the size is $12$.

![Ploting (3, 4)](pictures/plot_34.png)

In `plot()`, when `x` and `y` are not a single value, then they must be of the same size. If their size is $1 \times n$, then it means to plot a line chart with $n$ points where each point with the horizontal coordinates of elements in `x` and the vertical coordinates of elements in `y`:
```MATLAB
>> x = [2 5 3 8]
x = 1×4
     2     5     3     8
>> y = [-3 4 -1 3]
y = 1×4
     -3     4     -1     3
>> plot(x, y, 'Marker', '.', 'MarkerSize', 12)
```

![Ploting some points and line chart](pictures/plot_linechart.png)

**Multiple Lines**

We can plot several such line charts by `plot(x1, y1, x2, y2, ...)`.

We can also plot the graph of function by first specifying the dependent variables and then assign them to a function:
```MATLAB
>> x = 0:pi/6:pi
x = 1×7
     0     0.5236     1.0472     1.5708     2.0944     2.6180     3.1416
>> y = sin(x)
y = 1×7
     0     0.5000     0.8660     1.0000     0.8660     0.5000     0.0000
>> plot(x, y, 'Marker', '.', 'MarkerSize', 15)
```

![Ploting Sine](pictures/plot_sin.png)

**Attributes**

The following are some basic attributes:
- Marker Style:
  - `Marker`: the symbol shape of vector 
    - circle `o`
    - star `*`
    - dot `.`
    - square `s`
    - up triangle `^`
    - down triangle `v`
    - pentagram `p`
    - hexagram `h`.
  - `MarkerSize`: the size of symbol. It must be a positive number, and the default value is $6$.
  - `MarkerEdgeColor`: the colour of the edge. See at `Color`.
  - `MarkerFaceColor`: the colour of the interior of the symbol. See at `Color`
- Line Style
  - `Color`: the colour of the line, we have
    - red `r`
    - blue `b`
    - green `g`
    - cyan `c`
    - yellow `y`
    - black `k`
    - white `w`
  - `LineStyle`: the line 
    - solid line `-`
    - dotted line `--`
    - pointed line `:`
    - dot-pointed line `-.`
    - no line `none`
  - LineWidth: the width of line, the default value is $0.5$ pound

**Title**

We can entitle a graph by `title('...')`, where the fontsize can be adjusted by `'FontSize', ..`. An advanced usage is that we can write math formulas by specifying the interpreter as latex:
```MATLAB
title('$y = \sin x$ for $x \in [0, \pi]$', 'Interpreter', 'latex', 'FontSize', 16)
```
![Sine with title](pictures/plot_sin_title.png)

**Label**

We can specify the label of the both axes by `xlabel('...')` and `ylabel('...')`. Similarly, we can use the latex.
```MATLAB
xlabel('$t$ time in second', 'Interpreter', 'latex')
ylabel('$d$ distance in metre', 'Interpreter', 'latex')
```

![Sine with title and labels](pictures/plot_sin_title_labels.png)

**Axis**

We can restrict the boundary and adjust the ratio of the axes by `axis()`.

`axis([xmin xmax ymin ymax])` specifies the initial boundary, where `xmin`, `ymin` are the minimum value and `xmax`, `ymax` are the maximum value in the axes, respectively.

For the ratio of the axes:
- `axis equal`: equal unit scale length for the axes
- `axis square`: nake the entire drawing frame a square, where the scale length are not always equal
- `axis normal`: turn back to default
- `axis tight`: Make the axis range fit the graph closely.
- `axis off`: not display the axis and scale, but only the graph
- `axis on`: display the axis and scale

### Simple Related Plot Functions

**hold**

If we want to plot several graphs, we can type `hold on` so that the previous graph will not be erased when ploting new graphs
```MATLAB
plot(x, y, 'Marker', '.', 'MarkerSize', 15)
>> hold on
>> plot(x, y, 'Marker', '.', 'MarkerSize', 15)
>> y2 = cos (x)
y2 = 1×7
     1.0000     0.8660     0.5000     0.0000     -0.5000     -0.8660     -1.0000
>> plot(x, y2, 'Marker', '.', 'MarkerSize', 15, 'Color', 'r')
```
![Sine and Cosine](pictures/plot_sin_cos.png)

If your want to off the mode, type `hold off`. 

**grid**

In addition, we can use `grid on` and `grid off` to or to not show the grid.

**figure**

If we want to plot several graph in a single script, we can use `figure(n)` to create a new, empty figure window with number `n`. And, we can call again by `figure(n)` too. 
```MATLAB
% plot function trying

x = 0:pi/6:pi;
y = sin(x);
plot(x, y, 'Marker', '.', 'MarkerSize', 15);
title('$y = \sin x$ for $x \in [0, \pi]$', 'Interpreter', 'latex', 'FontSize', 16);
xlabel('$t$ time in second', 'Interpreter', 'latex');
ylabel('$d$ distance in metre', 'Interpreter', 'latex');
axis([-1 4 -2 2]);

figure(2);
x2 = 0:0.5:3;
y2 = exp(x2);
plot(x2, y2, 'Marker','*', 'Color', 'c', 'MarkerEdgeColor', 'b');
title('Values of $e^x$ for $x \in [0, 3]$', 'Interpreter', 'latex', 'FontSize', 16);
```

![e^x in Figure 2](pictures/plot_e^x.png)

Note that there are two figures now.

**legend**

Add a legend box in the figure window to show the labels.

```MATLAB
figure(2);
x2 = 0:0.5:3;
y2 = exp(x2);
y3 = log(x2)
hold on
plot(x2, y2, 'Marker','*', 'Color', 'c', 'MarkerEdgeColor', 'b');
plot(x2, y3, 'Marker','*', 'Color', 'r', 'MarkerEdgeColor', 'b')
title('Values of $e^x$ and $log(x)$ for $x \in [0, 3]$', 'Interpreter', 'latex', 'FontSize', 16);

legend('y = e^x', 'y = log(x)')
```
Note that the order in legend must align with that as defined, and now the newest version of MATLAB allow us to use latex automatically in legend.

![Legend](pictures/plot_legend.png)