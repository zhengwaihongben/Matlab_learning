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
    - hexagram `h`
    - no point `none`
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

Note that the attributes and values are bounded by `''`, except the numerical values.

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

Add a legend box in the figure window to show the labels, by `legend('label1', ...)`.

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
Note that the order in legend must align with that as defined, and we can also use latex in legend.

![Legend](pictures/plot_legend.png)

**clf**

`clf` is to clears the figure window by removing everything from it.


## Introduction to File Input/Output

Now, we enter the part of interacting with files in MATLAB.

We may usually need to input to a scirpt from a data file that has been created by another source, or to store output in an external file. There are three basic operations/*modes* on files:
- read from
- written to
- appended to

*Writing to a file* means writing to a file from the beginning, and *appending to a file* to also writing, but starting at the end of the file rather the beginning. 

### Writing Data to a File

The `save` command can be used to write data from a matrix to a data file, or to append to a data file.

For instance, if you have a variable called `name_var` in your workspace, you can save it in a document `filename` by `save filename name_var -ascii`, where the quantifer `-ascii` is used when creating a text or data file. The new document is saved in the current path. Note that it `filename` exists, the command will overwrite the original document.
```MATLAB
>> mat1 = randi([-10,10], 3, 4)
mat1 = 3×4
      7      9     -5     10
      9      3      1     -7
     -8     -8     10     10
>> save testing.dat mat1 -ascii
```
There are three main type/suffix of document that we can access: `.txt`, `.dat` and `.mat`.
- `.txt` is pure text, which is highly readable and accessible for different platform.
- `.dat` is an universal type of data document without a fixed format. It can be either text (by `-ascii`) or binary file.
- `.mat` is a specialised binary file for MATLAB, which is able to store complex data.

You can see the content of `filename` by `type filename`
```MATLAB
>> type testing.dat
   7.0000000e+00   9.0000000e+00  -5.0000000e+00   1.0000000e+01
   9.0000000e+00   3.0000000e+00   1.0000000e+00  -7.0000000e+00
  -8.0000000e+00  -8.0000000e+00   1.0000000e+01   1.0000000e+01
```
Note that when the data is saved by text, the numbers are usually in scientific notation.

### Appending Data to a Data File

Once a text file exists, data can be appended to it by adding the quantifier `-append`: `save fiilename name_var - ascii - append`
```MATLAB
>> mat2 = randi([-10,10], 2, 3)
mat2 = 2×3
     10      6     -2
      0     -8      9

>> type testing.dat
   7.0000000e+00   9.0000000e+00  -5.0000000e+00   1.0000000e+01
   9.0000000e+00   3.0000000e+00   1.0000000e+00  -7.0000000e+00
  -8.0000000e+00  -8.0000000e+00   1.0000000e+01   1.0000000e+01
   1.0000000e+01   6.0000000e+00  -2.0000000e+00
   0.0000000e+00  -8.0000000e+00   9.0000000e+00
```
Note that although technically any size matrix could be appended, it is recommended to append the martrices with the same number of columns in order to read the data by `load` later.

### Reading From a File

`load` command is used to read from a file. If the size of a document is whole, then `load filename` create a variable(matrix) with the same name as the file in the workspace. Note that if you append a new matrix to the file and then laod it, the matrix loaded is in new size:
```MATLAB
>> who

Your variables are:
ans       mat1      mat2

>> load testing.dat

Error using load
Unable to read file "testing.dat". Input must be a MAT-file or an ASCII file containing numeric data with same number of columns in each row.

>> mat3 = randi([-10,10], 3, 5)

mat3 = 3×5
      5      -7      -5      7       9
     -2       4     -10      4     -10
      3     -10      -8     -4      -1

>> mat4 = randi([-10,10], 2, 5)

mat4 = 2×5
     -2      6      0     3      5
      6     -7     -1     4     -5

>> save testing2.dat mat3 -ascii

>> save testing2.dat mat3 -ascii -append

>> type testing2.dat

   5.0000000e+00  -7.0000000e+00  -5.0000000e+00   7.0000000e+00   9.0000000e+00
  -2.0000000e+00   4.0000000e+00  -1.0000000e+01   4.0000000e+00  -1.0000000e+01
   3.0000000e+00  -1.0000000e+01  -8.0000000e+00  -4.0000000e+00  -1.0000000e+00
   5.0000000e+00  -7.0000000e+00  -5.0000000e+00   7.0000000e+00   9.0000000e+00
  -2.0000000e+00   4.0000000e+00  -1.0000000e+01   4.0000000e+00  -1.0000000e+01
   3.0000000e+00  -1.0000000e+01  -8.0000000e+00  -4.0000000e+00  -1.0000000e+00

>> load testing2.dat

>> testing2

testing2 = 6×5
      5      -7      -5      7       9
     -2       4     -10      4     -10
      3     -10      -8     -4      -1
      5      -7      -5      7       9
     -2       4     -10      4     -10
      3     -10      -8     -4      -1

>> who

Your variables are:

ans       mat1      mat2      mat3      mat4      testing2  
```

### Interactive write and read

Since `save` and `load` can only deal with texts, two new commands with flexible functions are introduced in R2019a.

**writematrix()**

`writematrix()` command is used to write a matrix with separator into a text or an excel document. The basic syntax is that if you have a matrix `mat_name`, then you can create a document name `filename` by `writematrix(mat_name, filename)` where you can specify the type of file by suffix(extension name):
```MATLAB
>> mat3
mat3 = 3×5
      5      -7      -5      7       9
     -2       4     -10      4     -10
      3     -10      -8     -4      -1

>> writematrix(mat3, 'testing3.dat')

>> type testing3.dat

5,-7,-5,7,9
-2,4,-10,4,-10
3,-10,-8,-4,-1
```

Besides `.txt`, `.dat` and `.mat`, we can now also save the matrix by `.csv`, and by excel `.xls` and `.xlsx`. `.xlsx` is the new format of excel with higher compatibility, so it is recommended to use `.xlsx`.

For `.csv` and excel form, the formal syntax is `writematrix(mat_name, 'filename', 'Name', 'Value')`, where `'Name'` is the parameter and `'value'` is the respective value.

Common `Nama-Value` parameters:
- `'Delimiter'`: to specify the delimiter/separator, such as `';'`, `','`, `'tab'`.
- `'Sheet'`: to specify the name or number of excel sheet, such as `2`, `'Data'`.
- `'Range'`: to specify the range of excel cells to be written, such as `A3:E8`.

For example
```MATLAB
>> mat3
mat3 = 3×5
      5      -7      -5      7       9
     -2       4     -10      4     -10
      3     -10      -8     -4      -1
>> writematrix(mat3, 'testing4.xlsx', 'Sheet', 1, 'Range', 'B3:F5')
```
Then you can find a new excel document with above matrix in the path.

**readmatrix()**

Similar to `load`, we can load a data from existing documents by: `var = readmatrix('filename')`
```MATLAB
>> type testing3.dat
-2,6,0,3,5
6,-7,-1,4,-5

>> mat4_1 = readmatrix('testing3.dat')
mat4_1 = 2×5
     -2      6      0     3      5
      6     -7     -1     4     -5
```
It also have the name-value parameters so the formal syntax is `var = readmatrix('filename', 'Name', 'Value')`.
- `'Range'`: for excel, to specify the range to be read, such as `'B2:F10'`
- `'Sheet'`: for excel, to specify the sheet to be read,
- `'DataLines'`: for `.csv` or texts, to specify the lines to be read, such as `[3, 100]` mean from line 3 to line 100.
- `'Encoding'`: to specify the encoding for texts, such as `'UTF-8'`.

For example
```MATLAB
>> readmatrix('testing4.xlsx', 'Range', 'C3:E4')
ans = 2×3
     -7      -5     7
      4     -10     4
```

If a null data or a text is read, then `readmatrix()` will transform it to `NaN`, instead of returning error.

**Appending new data**

Note that `writematrix()` does not provide `append` parameter so that we cannot append new data into existing documents. But, we can do so by: load the document, splicing matrices, write the new matrix into the docuemnt.  

For example
```MATLAB
>> mat4_1
mat4_1 = 2×5
     -2      6      0     3      5
      6     -7     -1     4     -5
>> mat5 = randi([-10, 10], 3, 5)
mat5 = 3×5
      4     -8     -3      5      4
      3      0      2     -5      8
     -7     10     -6      0     10
>> mat5_1 = [mat4;mat5]
mat5_1 = 5×5
     -2      6      0      3      5
      6     -7     -1      4     -5
      4     -8     -3      5      4
      3      0      2     -5      8
     -7     10     -6      0     10
>> readmatrix('testing4.xlsx', 'Range', 'B3:F5')
ans = 3×5
      5      -7      -5      7       9
     -2       4     -10      4     -10
      3     -10      -8     -4      -1
>> writematrix(mat5_1, 'testing4.xlsx')
>> readmatrix("testing4.xlsx")
ans = 3×6
      4     -8     -3      5      4       9
      3      0      2     -5      8     -10
     -7     10     -6      0     10      -1
```


## User-defined Functions that Return a Single Value

**User-defined functions** are the functions that the programmers define and custome, and then use in either the Command Window or in a script.

### Function Definitions

A basic way to define a new function is by `function` command, which is a block of codes about the function in the scripts. The complete syntax is:
```MATLAB
function output = function_name(input)

% Block comment of the function

Statesments

end
```
where `function output = function_name(input)` is called the header of the function. Of course, the input of a functions can be multiple. Note that `Statesments` must include putting a value in the output argument.

For example, the following is a script of name `midpoint.m`
```MATLAB
% This is a trying script of user-defined function, with defining the midpoint function

function mid = midpoint(x1, x2)
% Midpoint function

mid = (x1 + x2)/2

end
```
We can display the content of by `type` command
```MATLAB
>> type midpoint.m

% This is a trying script of user-defined function, with defining the midpoint function

function mid = midpoint(x1, x2)
% Midpoint function

mid = (x1 + x2)/2;

end
```

**Structure of Scripts and Functions**

In order to manage the documents effectively, it is highly recommended to write the user-defined function in an independent script(`.m`). 

Each script with functions has a *main function*, which must be the first function defined in the script. The main function must be name as same as the script name. Meanwhile, we can define other functions after the main functions, which are known as *subfunction*. The subfunctions can only be called by the main functions or other subfunctions in the same script.

### Calling a Function

If we have a function(a script with the main function) `name` and in the current path, then we can directly call it by `name(input)`.
```MATLAB
>> midpoint(4, 10)
ans =
     7
>> var = midpoint(-3, 10)
var =
    3.5000
```
We can also call a function within another function
```MATLAB
>> abs(midpoint(-3, -9))
ans =
     6
>> fprintf('The midpoint of -3 and -9 is: %.2f \n', midpoint(-3,-9))
The midpoint of -3 and -9 is: -6.00 
```
Since the user-functions is defined in a script, we can use `help name` to show the block comment.

### Calling a User-defined Function From a Script

Not only the command window can call the functions, but also other scripts in the same path. 

Suppose we have the function `midpoint` as above, and another script `midpoint_application.m`:
```MATLAB
% This is a script for application of midpoint function.

x1 = input('Please enter the first number: ');
x2 = input('Please enter the second number: ');

mid = midpoint(x1, x2);

fprintf('The midpoint of %.2f and %.2f is %.2f\n', x1, x2, mid)
```
Then, running `midpoint_application.m`:
```MATLAB
>> midpoint_application
Please enter the first number: 10
Please enter the second number: -5
The midpoint of 10.00 and -5.00 is 2.50
```
Note that if the input are vectors or matrix, the outpt(if the function statesment is legal) can also be a vector or a matrix.

In general, a script that calls function(s) is what we will call a MATLAB program.


### Functions with Local Variables

In many cases, the calculations in a function are complicated and may require the use of extra variables within the function, which are called *local varibles*.

The following function is to calculate the volumn of ellipsoidal shell:

**Function script**: `ellipsoidal_shell.m`
```MATLAB
% This is a function to calculate the volume of ellipsoidal shells.
% Inputs: 
% a1, b1, c1 semi-axes of the outer ellipse
% a2, b2, c2 semi-axes of the inner ellipse.
% where a2 < a1, b2 < b1, c2 < c1.
% Output: V volume
% Formula of Volume of Ellipses: V = (4/3)*pi*a*b*c
% Main formula: V = (4/3)*pi*(a1*b1*c1 - a2*b2*c2)

function V = ellipsoidal_shell(a1, b1, c1, a2, b2, c2)
% Volumne equals to the difference of that of the outer and inner ellipse
% V = V1 - V2

V = V_ellipse(a1, b1, c1) - V_ellipse(a2, b2, c2);

end

function V_e = V_ellipse(a, b, c)
% Volume of ellipse

V_e = (4/3)*pi*a*b*c ; 

end
```
**Execution script**: `ellipsoidal_shell_exe.m`
```MATLAB
% Execution document of calculating volume of ellipsoidal shells

a1 = input('Enter the semi-axis a of the outer ellipse: ');
b1 = input('Enter the semi-axis b of the outer ellipse: ');
c1 = input('Enter the semi-axis c of the outer ellipse: ');

a2 = input('Enter the semi-axis a of the inner ellipse: ');
b2 = input('Enter the semi-axis b of the inner ellipse: ');
c2 = input('Enter the semi-axis c of the inner ellipse: ');

V = ellipsoidal_shell(a1, b1, c1, a2, b2, c2);

fprintf('The volume of the shell is %.2f\n', V)
```
Then we demonstrate:
```MATLAB
>>  ellipsoidal_shell_exe
Enter the semi-axis a of the outer ellipse: 4
Enter the semi-axis b of the outer ellipse: 5
Enter the semi-axis c of the outer ellipse: 6
Enter the semi-axis a of the inner ellipse: 1
Enter the semi-axis b of the inner ellipse: 2
Enter the semi-axis c of the inner ellipse: 2
The volume of the shell is 485.90
```

### Introduction to Scope

It is important to understand the scope of variables, which is where they are valid. We cannot call a variable defined in the interior of a function. 

## Local Functions in scripts

After R2016b, it is allowed to include functions within a script file, at the end of the script file. Functions that are contained within a script code file are local functons to that script and can only be called from within the script code fule. Local functions allow users not to create a brunch of documents.

For example, we can combine `ellipsoidal_shell.m` and `ellipsoidal_shell_exe.m` into a single script with local functoins:

`ellipsoidal_shell_local.m`:
```MATLAB
% This is a function to calculate the volume of ellipsoidal shells with local function.
% Inputs: 
% a1, b1, c1 semi-axes of the outer ellipse
% a2, b2, c2 semi-axes of the inner ellipse.
% where a2 < a1, b2 < b1, c2 < c1.
% Output: V volume
% Formula of Volume of Ellipses: V = (4/3)*pi*a*b*c
% Main formula: V = (4/3)*pi*(a1*b1*c1 - a2*b2*c2)

a1 = input('Enter the semi-axis a of the outer ellipse: ');
b1 = input('Enter the semi-axis b of the outer ellipse: ');
c1 = input('Enter the semi-axis c of the outer ellipse: ');

a2 = input('Enter the semi-axis a of the inner ellipse: ');
b2 = input('Enter the semi-axis b of the inner ellipse: ');
c2 = input('Enter the semi-axis c of the inner ellipse: ');

V = ellipsoidal_shell(a1, b1, c1, a2, b2, c2);

fprintf('The volume of the shell is %.2f\n', V)

function V = ellipsoidal_shell(a1, b1, c1, a2, b2, c2)
% Volumne equals to the difference of that of the outer and inner ellipse
% V = V1 - V2

V = (4/3)*pi*(a1*b1*c1 - a2*b2*c2);

end
```
and then:
```MATLAB
>> ellipsoidal_shell_local
Enter the semi-axis a of the outer ellipse: 4
Enter the semi-axis b of the outer ellipse: 5
Enter the semi-axis c of the outer ellipse: 6
Enter the semi-axis a of the inner ellipse: 3
Enter the semi-axis b of the inner ellipse: 2
Enter the semi-axis c of the inner ellipse: 4
The volume of the shell is 402.12
```

### Other Interesting Features

- `doc ...`: besides `help` which show a list of explanation, we can use `doc function_name` to look the detail explanation about the function directly on a HTML page.
- `formatSpec`: is a detail introduction about format specifiers. We can see this by `doc formatSpec`.

 