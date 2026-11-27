# Data Structures

*Data sturctures* are vaiables that store more that one value, where the values should somehow be logically related. Array `[...]`, which we have worked with, is one of the data structures. An array is a data structure in which all of the values are logically related in that they are of the same type. 

A *cell array* is a kind of data structure that stores values of different types. Cell arrays can be vectors or matrices. 

*Structures* are data structures taht group together values that are logically related, but are not the same thing and not necessarily the same type. The different values are stored in separate *fields* of the structure. Sturctures can be used to set up a database of information.

## Cell Arrays

Cell arrays are the arrays that can store different types of values.

### Creating Cell Arrays

A cell array can be created by curly braces, directly:
```MATLAB
>> cellarray1 = {23, 'ben', "abcde", 1:2:11}
cellarray1 =
  1×4 cell array
    {[23]}    {'ben'}    {["abcde"]}    {[1 3 5 7 9 11]}
```
We can create a column vector cell array by separating the values by semicolons:
```MATLAB
>> cellarray2 = {23; 'ben'; "abcde"; 1:2:11}
cellarray2 =
  4×1 cell array
    {[          23]}
    {'ben'         }
    {["abcde"     ]}
    {[1 3 5 7 9 11]}
```
and thus we can create a matrix cell array by `{ , ; , }`:
```MATLAB
>> cellarray3 = {23, 'ben'; "abcde", 1:2:11}
cellarray3 =
  2×2 cell array
    {[     23]}    {'ben'         }
    {["abcde"]}    {[1 3 5 7 9 11]}
```
The type of these objects are `cell`.

If the size of a desired cell array is known, we can preallocate the array by creating an empty `m × n` cell array by function `cell(m, n)`:
```MATLAB
>> cellarray4 = cell(3, 2)
cellarray4 =
  3×2 cell array
    {0×0 double}    {0×0 double}
    {0×0 double}    {0×0 double}
    {0×0 double}    {0×0 double}
```

### Referring to and Displaying Cell Array Elements and Attributes

We can access the elements of cell arrays by `name{i}`
```MATLAB
>> cellarray1{2}
ans =
    'ben'
```
however, if we use `()`, a new cell is gained:
```MATLAB
>> cellarray1(2)
ans =
  1×1 cell array
    {'ben'}
```
For matrix cell arrays, we can use `{i, j}` to access the `i`-th row and `j`-column element:
```MATLAB
>> cellarray3{2, 1}
ans = 
    "abcde"
```
If a certain element of a cell array is also an array, we can access the element of the array by nested indice `name{i, j}(n)`:
```MATLAB
>> cellarray3{2, 2}(5)
ans =
     9
```

Of course, we can assign or change the values of a cell array by `name{i, j} = ...`:
```MATLAB
>> cellarray4{1, 1} = -2:2:8
cellarray4 =
  3×2 cell array
    {[-2 0 2 4 6 8]}    {0×0 double}
    {0×0 double    }    {0×0 double}
    {0×0 double    }    {0×0 double}
```
and we can assign `[]` to a certain element so as to delete it.

There are several methods for displaying cell arrays. `celldisp()` function displays the contents of all elements of the cell array:
```MATLAB
>> celldisp(cellarray3)
cellarray3{1,1} =
    23
cellarray3{2,1} =
abcde
cellarray3{1,2} =
ben
cellarray3{2,2} =
     1     3     5     7     9    11
```

We can use `length()` and `size()` to get the length and size of a cell array.

### Storing strings in cell arrays

For a cell array consists of `char`, we can use `strlength()` function to reture a vector or a matrix that each element is the length of `char` at each position:
```MATLAB
>> cellarray5 = {'ben', 'James', 'fdafda'}
cellarray5 =
  1×3 cell array
    {'ben'}    {'James'}    {'fdafda'}
>> strlength(cellarray5)
ans = 1×3
     3     5     6
```
Note that if any element in the cell array are not `char`, then an error is returned.

`string()` can also change a cell array in to an array vector:
```MATLAB
>> string(cellarray5)
ans = 
  1×3 string array
    "ben"    "James"    "fdafda"
```

For a cell array consists of `char`, we can use `strjoin(.. , '.')` to create a new `char` of the elements of the cell array by a specific connector:
```MATLAB
>> cellarray6 = {'dafg', 'gh4h3', 'dgdg'}
cellarray6 =
  1×3 cell array
    {'dafg'}    {'gh4h3'}    {'dgdg'}
>> strjoin(cellarray6)
ans =
    'dafg gh4h3 dgdg'
```
and conversely, we can use `strsplit(.. , '.')` to new cell array by connector from a given `char`:
```MATLAB
>> date = '2027/02/04'
date =
    '2027/02/04'
>> strsplit(date, '/')
ans =
  1×3 cell array
    {'2027'}    {'02'}    {'04'}
```
but for `string`, a new string vector is generated.

For a vector of `string` or `char`, we can use `cellstr()` to create a new cell array consists of the elements:
```MATLAB
>> cellstr(["dgdg", 'dfadf', "hrht"])
ans =
  1×3 cell array
    {'dgdg'}    {'dfadf'}    {'hrht'}
```

One more function is `iscellstr()`, which returns logical true if a cell array consists of all strings.

## Structures

*Sturctures* are data structures that group together values that are logically related in what are called fields of the structure. It is similar to *dictionary* in python. Structures are very useful for data processing.

### Creating and Modifying Structure Variables

A structure can be created by `struct()`. The general syntax is: `struct('field_name', field_value)`:
```MATLAB
>> struct1 = struct('name', 'ben', 'age', 20, 'gender', 'M', 'weight', 73, 'height', 1.77)
struct1 = 
  struct with fields:

      name: 'ben'
       age: 20
    gender: 'M'
    weight: 73
    height: 1.7700
>> class(struct1)
ans =
    'struct'
```
where `field_name` must be of `char` or `string`.

Another way to create a `struct` is by dot operator to refer to the fields and corresponding values, which is by `struct_name.field_name = value;`:
```MATLAB
>> struct2.name = "LeBron"
struct2 = 
  struct with fields:

    name: "LeBron"
>> struct2.age = 42
struct2 = 
  struct with fields:

    name: "LeBron"
     age: 42
>> struct2.height = 2.06
struct2 = 
  struct with fields:

      name: "LeBron"
       age: 42
    height: 2.0600
>> struct2.weight = 113
struct2 = 
  struct with fields:

      name: "LeBron"
       age: 42
    height: 2.0600
    weight: 113
```

After creating a `structure`, we can access the field values by `name.field_name`:
```MATLAB
>> struct1.age
ans =
    20
```
so that we can directly change the field values by assigning a new value:
```MATLAB
>> struct1.age = 21
struct1 = 
  struct with fields:

      name: 'ben'
       age: 21
    gender: 'M'
    weight: 73
    height: 1.7700
```

We can also display a `structure` by `disp()`
```MATLAB
>> disp(struct2)
      name: "LeBron"
       age: 42
    height: 2.0600
    weight: 113
```
However, `fprintf()` can only print individual fields, but not the entire `strucutre`:
```MATLAB
>>  fprintf('The weight of %s is %d kg.\n', struct2.name, struct2.weight)
The weight of LeBron is 113 kg.
```
To remove a field from a structure, we can use `rmfield(name, field_name)` function:
```MATLAB
>> rmfield(struct1, 'age')
ans = 
  struct with fields:

      name: 'ben'
    gender: 'M'
    weight: 73
    height: 1.7700
```

### Related Structures Functions

There are some functions that can be used with structures in MATLAB. 

`isstruct()` returns logical true if the argument is a `structure`, and `isfield(struct, 'field_name')` returns logical true if `field_name` is a field of structure `struct`:
```MATLAB
>> Jayson = struct('name', 'Jayson', 'age', 28, 'gender', 'M', 'weight', 95, 'height', 2.03);
>> isstruct(Jayson)
ans =
  logical
   1
>> isfield(Jayson, 'score')
ans =
  logical
   0
```

`fiedlenames(struct)` returns a cell array with each element the field names of structure `struct`:
```MATLAB
>> fieldnames(Jayson)
ans =
  5×1 cell array
    {'name'  }
    {'age'   }
    {'gender'}
    {'weight'}
    {'height'}
```

### Vectors of Structures

In many cases, information would normally be stored in a vector of structures, rather than in individual structure variables. Basically, they are vectors that each element is a `structure`. By this sense, we can create a vector of structures by vector methods. For example:
```MATLAB
>> People = struct('name', 'ben', 'age', 20, 'gender', 'M', 'weight', 73, 'height', 1.77);
>> People(2) = struct('name', 'LeBron', 'age', 41, 'gender', 'M', 'weight', 113, 'height', 2.06)
People = 
  1×2 struct array with fields:
    name
    age
    gender
    weight
    height
>> People(3) = struct('name', 'Jayson', 'age', 28, 'gender', 'M', 'weight', 95, 'height', 2.03)
People = 
  1×3 struct array with fields:
    name
    age
    gender
    weight
    height
```
and 
```MATLAB
>> class(People)
ans =
    'struct'
>> size(People)
ans = 1×2
     1     3
```
`People` essentially store a table of:
|name|age|gender|weight|height|
|---|---|---|---|---|
|ben|20|M|73|1.77|
|LeBron|42|M|113|2.06|
|Jayson|28|M|95|2.03|

We can access the `i`-list of `People` by `People(i)`, and access the field by `People(i).field_name`:
```MATLAB
>> People(3)
ans = 
  struct with fields:

      name: 'Jayson'
       age: 28
    gender: 'M'
    weight: 95
    height: 2.0300
>> People(3).weight
ans =
    95
```

Since the vectors of structures are also vectors, we can loop through them. For instance, we can print the details by:
```MATLAB
>> for i = 1:length(People)
disp(People(i))
end
      name: 'ben'
       age: 20
    gender: 'M'
    weight: 73
    height: 1.7700
      name: 'LeBron'
       age: 41
    gender: 'M'
    weight: 113
    height: 2.0600
      name: 'Jayson'
       age: 28
    gender: 'M'
    weight: 95
    height: 2.0300
```

We can also access a vector of structure by fields directly, which is by `name.field_name`. For instance, we can create a new vector consists of all values of `field_name` in a structure vector `struct` by `[struct.field_name]`:
```MATLAB
>> height = [People.height]
height = 1×3
     1.7700     2.0600     2.0300
```
and then we can apply more vector functions on that.

We can assign an array to the value of a certain field, so that a subtable of a table is made.
```MATLAB
>> People(1).score = [0 0 0]
People = 
  1×3 struct array with fields:
    name
    age
    gender
    weight
    height
    score
>> People(2).score = [26 27 25]
People = 
  1×3 struct array with fields:
    name
    age
    gender
    weight
    height
    score
>> People(3).score = [20 31 24]
People = 
  1×3 struct array with fields:
    name
    age
    gender
    weight
    height
    score
>> People(3).score(2)
ans =
    31
>> People(2).score
ans = 1×3
     26     27     25
>> People(2)
ans = 
  struct with fields:

      name: 'LeBron'
       age: 41
    gender: 'M'
    weight: 113
    height: 2.0600
     score: [26 27 25]
```

### Nested Structures and Vectors of Nested Structures

A nested structure is a structure in which at least one member is itself a structure. We can regard it as a higher-dimensional table.

We can either create a nested structure by `struct()` and dot operators. And, to access the element of the inner structure, we need to use two `.`:
```MATLAB
>> pt1 = struct('x', 2, 'y', 5)
pt1 = 
  struct with fields:

    x: 2
    y: 5
>> pt2 = struct('x', 7, 'y', -4)
pt2 = 
  struct with fields:

    x: 7
    y: -4
>> lineseg = struct('endpoint1', pt1, 'endpoint2', pt2)
lineseg = 
  struct with fields:

    endpoint1: [1×1 struct]
    endpoint2: [1×1 struct]
>> lineseg.endpoint1.y
ans =
     5
```

All of the operations about `structure` mentioned can be applied on the nested structures.

We can definitely create a vector of nested structures. 


## Advanced Data Structures

MATLAB has several types of data structures in addition to the arrays, cell arrays, and structures that we ahve already seen.

### Categroical Arrays

*Categorical arrays* are a type of array that allows one to store a finite, countable number of different possible values. Categorical arrays can be used to store the labels, expecially when dealing with statistical data.

`categorical()` function is used to create a categorical array. If we have a data of repeated labels, we can produce a vector of the labels. Suppose we have an array:
```MATLAB
>> subjects = ["Phys", "Math", "Phi", "Phi", "Math", "Phys", "Phi", "Phys", "Math"]
subjects = 
  1×9 string array
    "Phys"    "Math"    "Phi"    "Phi"    "Math"    "Phys"    "Phi"    "Phys"    "Math"
>> class(cat1)
ans =
    'categorical'
```
`categorical()` function turns the type into `categorical`. Then, `categories()` returns the list of possible categories of a `categorical` as a cell column vector, sorted in alphabetical order:
```MATLAB
>> cat1_ca = categories(cat1)
cat1_ca =
  3×1 cell array
    {'Math'}
    {'Phi' }
    {'Phys'}
```
and `countcats()` and `summary()` shows the number of occurrences of each of the categories:
```MATLAB
>> countcats(cat1)
ans = 1×3
     3     3     3
>> summary(cat1)
cat1: 1×9 categorical
     Math      Phi      Phys      <> 
     3         3        3         0  
>> class(summary(cat1))
ans =
    'struct'
```
where `<>` refers to the missed values or undefined values.

### Tables

A **table** is a data structure that stores information in a table format with rows and columns, each of which can be mnemonically labeled. You may regard it as Pandas DataFrame of Python or Excel. 

The most convenient property of table is that it can deal with vectors of different types. If we have some vectors `v1`, `v2`, ... , `vn` of same size, we can make a `table` by `table(v1, v2, ... , 'RowNames', vn)`, where `RowNames` is to specify the row, and `v1`, ... should be column vectors and `vn` should be row vector:
```MATLAB
>> names = ["Ben", "LeBron", "Jayson"]
names = 
  1×3 string array
    "Ben"    "LeBron"    "Jayson"
>> height = [1.77; 2.06; 2.03]
height = 3×1
     1.7700
     2.0600
     2.0300
>> weight = [73; 113; 95]
weight = 3×1
      73
     113
      95
>> players = table(height, weight, 'RowNames', names)
players =
  3×2 table
              height    weight
              ______    ______
    Ben        1.77       73  
    LeBron     2.06      113  
    Jayson     2.03       95  
```
and we can access the table by `name(i, j)` where `i` refers to `vn` and `j` refers to `v1` ... :
```MATLAB
>> players(3, 2)
ans =
  table
              weight
              ______
    Jayson      95  
	Get insights using Copilot
>> players(1:2, 1:2)
ans =
  2×2 table
              height    weight
              ______    ______
    Ben        1.77       73  
    LeBron     2.06      113  
```
Or, we can specify which rows we want by `name({'row_i', 'row_j', ...}, m)`:
```MATLAB
>> players({'Ben', 'Jayson'}, 2)
ans =
  2×1 table
              weight
              ______
    Ben         73  
    Jayson      95  
>> players(:, "height")
ans =
  3×1 table
              height
              ______
    Ben        1.77 
    LeBron     2.06 
    Jayson     2.03 
```
Note that the rows are specified by single quote.

We can use `summary()` function to show the variables and some statistical data:
```MATLAB
>> summary(players)
>> summary(players)
players: 3×2 table
Row Names:
    Row: cell array of character vectors
Variables:
    height: double
    weight: double
Statistics for applicable variables:
              NumMissing       Min          Median         Max           Mean            Std    
    height        0           1.7700        2.0300        2.0600         1.9533         0.1595  
    weight        0               73            95           113        93.6667        20.0333 
```

