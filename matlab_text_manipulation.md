# Text Manipulation

In this chapter, we learn how to handle the texts, which are basically array and characters. There are a lot of built-in functions that are written to manipulate strings and character vectors.

## Characters, Character Vectors and String Arrays

MATLAB has two types to store the characters: `char` and `string`. 

### `char`

characters `char` are the type expressed by single quote `'`, such as `'x'`. It is essentially an array consists of several single character. For example, `hello` is actually a `1 × 5` vector of elements `char`:
```MATLAB
>> array1 = 'hello'
array1 =
    'hello'
>> class(array1)
ans =
    'char'
```
We can see the size of `char` by function `size()`:
```MATLAB
>> size(array1)
ans = 1×2
     1     5
```
and the length by `length()`:
```MATLAB
>> length(array1)
ans =
     5
```

As `char` is array, we can, of course, apply operations of matrices and vectors on `char`. For example, `transpose()` create a new array the transpose of the argument:
```MATLAB
>> array2 = transpose(array1)
array2 =
  5×1 char array
    'h'
    'e'
    'l'
    'l'
    'o'
```
and we can access the `i`-th element of a `char` array `name` by `name(i)`:
```MATLAB
>> array1(3)
ans =
    'l'
```
If we apply the numerical operations of arrays on `char`, the outcomes would be computed by the ASCII codes of the elements:
```MATLAB
>> 3 * array1
ans = 1×5
     312     303     324     324     333
```


### `string`

`string` is a type used to store a group of characters, expressed by double quote `"`. 
```MATLAB
>> string1 = "hello"
string1 = 
    "hello"
>> class(string1)
ans =
    'string'
```
The main difference between `string` and `char` is that MATLAB see a string, such as `"hello"` as a whole, no matter how many characters in it. We can see that by examining the size:
```MATLAB
>> size(string1)
ans = 1×2
     1     1
>> length(string1)
ans =
     1
```
If we want to know how many characters involved in a `string`, we use `strlength()`:
```MATLAB
>> strlength(string1)
ans =
     5
>> strlength(array2)
Error using strlength
First argument must be text. 
```
And note that it can not be applied on `char`. 

We can transform any type into `string` by function `string()`:
```MATLAB
>> array3 = 'testing'
array3 =
    'testing'
>> string2 = string(array3)
string2 = 
    "testing"
>> class(string2)
ans =
    'string'

>> x = 2
x =
     2
>> string(x)
ans = 
    "2"
```

### String Arrays

We can store several `string` in arrays by directly creating an array consists of the string
```MATLAB
>> string3 = "phone"
string3 = 
    "phone"
>> array5 = [string1, string2, string3]
array5 = 
  1×3 string array
    "hello"    "testing"    "phone"
>> class(array5)
ans =
    'string'
>> size(array5)
ans = 1×2
     1     3
```
You may notice that the size of a single `string` is `1 1`, which mean a `string` is actually a string array of length 1. 

Unlike `char`, we can not access the elements of `string` by `name(i)`. To do so, we need to use `name{i}(j)`, where `{i}` specifies the `i`-th element of the string array and `(j)` specifies the `j` element:
```MATLAB
>> array5{2}(4)
ans =
    't'
```
Thus, to access the `i` element of a string, we can use `name{1}(i)`. 

### Invisible Characters

Invisible characters are those used for formatting, unlike others such as `'A'`, `"hello"`. There are two types of invisible characters: *control characters* and *white space characters*.

Control characters are characters that cannot be printed, but accomplish a task to the devices, such as `Backspace`, `Enter`.

White space characters include the space, tab, newline. They can be typed, but nothing are printed or showed. For example, ` ` is a white space characters with ASCII code `32`:
```MATLAB
>> size(' ')
ans = 1×2
     1     1
>> char(32)
ans =
    ' '
```
`strtrim()` function is used to the leading and trailing spaces:
```MATLAB
>> pi_appr = ' 3.14  '
pi_appr =
    ' 3.14  '
>> strtrim(pi_appr)
ans =
    '3.14'
```

`newline` is a function to return a newline character
```MATLAB
>> array6 = newline
array6 =
    '
     '
```
It is actually a functionized expression of `\n`:
```MATLAB
s1 = fprintf('first\nsecond')
s2 = "first" + newline + "second";
```
The two codes have same effect.

Similarly, `\t` is same to clicking `Tab`, which is used to align the texts.



## Operations on Text

### Operations on Character Vectors

Besides the above method of creating `char`, we can also create them in scripts by `input()` function, by adding parameter `'s'`: `name = input('prompt', 's')`.
```MATLAB
% A script for trying character operations
char1 = input('Enter: ', 's')
class(char1)
```
```MATLAB
>> char_operations
Enter: 47
char1 =
    '47'
ans =
    'char'
```

We can use `blanks(n)` functions to create a character vector with `n` spaces:
```MATLAB
>> space_vec = blanks(5)
space_vec =
    '     '
>> length(space_vec)
ans =
     5
>> class(space_vec)
ans =
    'char'
```
A special skill is that if we print the tranpose of a blank vector:
```MATLAB
>> transpose(space_vec)
ans =
  5×1 char array
    ' '
    ' '
    ' '
    ' '
    ' '
>> disp(transpose(space_vec))
 
 
 
 
 
```
it actually looks like `newline`.

### Operations on Strings

A special point about string is that a string without any character `""` is not empty.
```MATLAB
>> string4 = ""
string4 = 
    ""
>> strlength(string4)
ans =
     0
>> isempty(string4)
ans =
  logical
   0
```
because MATLAB regards it as a scalar of size `1 × 1`. 
```MATLAB
>> size(string4)
ans = 1×2
     1     1
```

We can use plus `+` to join two strings:
```MATLAB
>> string5 = string1 + string2
string5 = 
    "hellotesting"
```
However, if you do so to `char`, MATLAB first translate them into the ASCII codes, then adds up the ocdes, and finally returns the corresponding character of the sum.

### Operations on Strings or Character Vectors

Mose functions can hve either strings or character vectors as input arguments. Unless specified otherwise, the type of result is always same to the input arguments.

**Concatenating**

Besides `+`, we can also use `strcat()` function to concatenate the strings, and it can also concatenate characters:
```MATLAB   
>> strcat(string1, string2)
ans = 
    "hellotesting"
>> array7 = 'abcd'
array7 =
    'abcd'
>> array8 = 'wxyz'
array8 =
    'wxyz'
>> strcat(array7, array8)
ans =
    'abcdwxyz'
>> strcat(array7, string5)
ans = 
    "abcdhellotesting"
>> strcat(string5, array7)
ans = 
    "hellotestingabcd"
```
Note that if we use `strcat()` to concatenate a `string` and a `char`, the result is in `string`. In addition, one more feature of `strcat()` is that it remove the trailing blanks for `char`:
```MATLAB
>> char2 = 'test  '
char2 =
    'test  '
>> strcat(char2, string5)
ans = 
    "testhellotesting"
```

**`sprintf`**

`sprintf()` has almost the same syntax to `fprintf()`, where the only difference is that it is used to create a string or a character vector with given texts. All of the formatting options for `fprintf` can also be used in `sprintf`. We can decide which of `char` and `string` to be printed by using `sprint('...')` and `sprint("...")`. In whole, it is to create customized text including formatting.
```MATLAB
char1 = input('Enter: ', 's');
class(char1);
sprintf("Trying: %s", char1)
```
```MATLAB
>> char_operations
Enter: 5
ans = 
    "Trying: 5"
```

For example, if we have `n` experiments and we need to plot the graph, we can use `title(sprintf("The result of %d-th experiment", i))` for `i = 1:n` to flexibly create titles.

**Removing Characters**

MATLAB has functions that will remove trailing and/or leading blanks or specific elements from strings and character vectors and also will delete specified characters and substrings. They are useful for data cleaning.

`deblank` function will remove trailing blank spaces from the end of text(both `char` and `string`):
```MATLAB
>> char3 = '  dfg  '
char3 =
    '  dfg  '
>> deblank(char3)
ans =
    '  dfg'
>> string7 = "  dfgdf  "
string7 = 
    "  dfgdf  "
>> deblank(string7)
ans = 
    "  dfgdf"
```

`strtrim()` function, as mentioned, removes both leading and trailing blanks, but not blanks in the middle.

`strip(... , 'spe')` function can be used to remove leading and trailing characters of both `char` and `string`, either whitespace or other specified characters, where `'spe'` is to specify which characters should be removed:
```MATLAB
>> array8
array8 =
    'wxyz'
>> strip(array8, 'w')
ans =
    'xyz'
>> array9 = 'wxyzw'
array9 =
    'wxyzw'
>> strip(array8, 'w')
ans =
    'xyz'
>> string8 = "wxyzw"
string8 = 
    "wxyzw"
>> strip(string8, 'w')
ans = 
    "xyz"
```

`erase(... , 'spe')` function can be used to remove all specified charactors in the array or string:
```MATLAB
>> string7
string7 = 
    "  dfgdf  "
>> erase(string7, 'd')
ans = 
    "  fgf  "
```

**Changing Case**

Functions `lower()` and `upper()` are used to convert text to all lowercase letters and uppercase letters:
```MATLAB
>> upper(string7)
ans = 
    "  DFGDF  "
```

**Comparing Strings**

There are several fucntions that compare strings or character vectors, nad return the boolean values. 

`strcmp(v1, v2)` compares both `char` vectors and `string` and return true if the elements are identical. 
```MATLAB
>> strcmp(string7, string8)
ans =
  logical
   0
```
Note that if a char vector have totally same elements with a string, then `strcmp()` return true even they have different type.
```MATLAB
>> strcmp(string7, char(string7))
ans =
  logical
   1
>> class(string7)
ans =
    'string'
>> class(char(string7))
ans =
    'char'
```

`strncmp(v1, v2, n)` compares only the first `n` characters in strings and ignores the rest. 
```MATLAB
>> strncmp(string7, char(string7), 5)
ans =
  logical
   1
```

Note that the lowercase and uppercase are differnt in general. If you want to igonre the case, you can use function `strcmpi(v1, v2)` and `strncmpi(v1, v2, n)`.

**Finding, Replacing, and Separating Strings**

`strfind(v1, 'c')` function receive two strings as input arguments, and then return the index where `'c'` appears.
```MATLAB
>> clear
>> str1 = "abcdefghijklmnopqrstuvwxyz"
str1 = 
    "abcdefghijklmnopqrstuvwxyz"
>> strfind(str1, 'g')
ans =
     7
>> strfind(str1, 'xy')
ans =
    24
>> str2 = 'abcabcefgfg'
str2 =
    'abcabcefgfg'
>> strfind(str2, 'bc')
ans = 1×2
     2     5
```
If the desired character vectors has more than one character, then the function return the index of the first character. If the character vector is not found, an empty array is returned.

A substring of a string is all strings that are a part of the string.

`strrep(string, oldsubstring, newsubstring)` function replaces `oldsubstring` with `newsubstring` within `string`:
```MATLAB
>> str3 = strrep(str1, 'lmn', 'bbb')
str3 = 
    "abcdefghijkbbbopqrstuvwxyz"
```

`count(string, 'c')` is used to find the number of character vector `'c'` in `string`:
```MATLAB
>> count(str3, 'b')
ans =
     4
```

`strtok(string, 'c')` is used to separate a string `string` into two new strings by delimeter `'c'`, where `'c'` is included in the second string. We can assign the output of `strtok` to some varaiables. If `'c'` is not specified, then `string` is separated by blank `' '` in default:
```MATLAB
>> str4 = "Hello this world"
>> [a, b] = strtok(str4)
a = 
    "Hello"
b = 
    " this world"
>> [a, b] = strtok(str4, 'l')
a = 
    "He"
b = 
    "llo this world"
```

### Operations on String Arrays

So far, we have foucsed mostly on individual strings, stored in either string scalars or character vectors. Now, we turn to the operations of string arrays.

We can create a `m × n` empty string array by `strings(m, n)`:
```MATLAB
>> strarray1 = strings(3, 4)
strarray1 = 
  3×4 string array
    ""    ""    ""    ""
    ""    ""    ""    ""
    ""    ""    ""    ""
```

We can also use `strlength()` to return a new matrix or a vector than each element is the length of string in the corresponding position:
```MATLAB
>> strarray2 = ["LeBron", "Kevin", "Jayson"]
strarray2 = 
  1×3 string array
    "LeBron"    "Kevin"    "Jayson"
>> strlength(strarray2)
ans = 1×3
     6     5     6
```
Similarly, the functions `upper()`, `lower()`, `strip()`, `strcmp()` and so on can also be applied on string arrays.

We can still use the index to access the string array. If we want to join a string to a certain element in a string array, we can concatenate use `+`, and then a new string array with joined string is created.
```MATLAB
>> strarray2 = ["LeBron", "Kevin", "Jayson"]
strarray2 = 
  1×3 string array
    "LeBron"    "Kevin"    "Jayson"
>> strarray3 = ["Ben", "Lee", "Dam"]
strarray3 = 
  1×3 string array
    "Ben"    "Lee"    "Dam"
>> strarray4 = [strarray3, strarray2]
strarray4 = 
  1×6 string array
    "Ben"    "Lee"    "Dam"    "LeBron"    "Kevin"    "Jayson"
>> "This is " + strarray4(2:4)
ans = 
  1×3 string array
    "This is Lee"    "This is Dam"    "This is LeBron"
```
and we can concatenate two array strings with equal size:
```MATLAB
>> strarray2 + " and " + strarray3
ans = 
  1×3 string array
    "LeBron and Ben"    "Kevin and Lee"    "Jayson and Dam"
```

`join()` function is used to concatenate strings corresponding elements of columns in a string array:
```MATLAB
>> newarray = [transpose(strarray2), transpose(strarray3)]
newarray = 
  3×2 string array
    "LeBron"    "Ben"
    "Kevin"     "Lee"
    "Jayson"    "Dam"
>> join(newarray)
ans = 
  3×1 string array
    "LeBron Ben"
    "Kevin Lee"
    "Jayson Dam"
```

## The `is` functions for text

There are several "is" functions for strings and character vectors, which return logical true or false.

**Check by each elements**

This kind of `is` functions check each element of arrays and then return a vector or matrix of `logical` of same size.

`isletter(array)` receives an array(both `char` and `string`) and return a vector of smae size that each element is the boolean value of whether the corresponding place is English letter:
```MATLAB
>> arr1 = "abc135"
arr1 = 
    "abc135"
>> arr2 = '3d9ef0'
arr2 =
    '3d9ef0'
>> isletter(arr1)
ans = 1×6 logical array
     1     1     1     0     0     0
>> isletter(arr2)
ans = 1×6 logical array
     0     1     0     1     1     0
```

`isspace(array)`, similarly, check if each element is blank `' '`:
```MATLAB
>> arr3 = 'zbc egw 5'
arr3 =
    'zbc egw 5'
>> arr4 = "d fdafe e 452 "
arr4 = 
    "d fdafe e 452 "
>> isspace(arr3)
ans = 1×9 logical array
     0     0     0     1     0     0     0     1     0
>> isspace(arr4)
ans = 1×14 logical array
     0     1     0     0     0     0     0     1     0     1     0     0     0     1
```

`isstrprop(array, 'class')` function is to check whether each element in `array` is of type `class`. There are several options for `class`: `alphanum` letters or numbers, `wspace` blank, `digit` numbers, `upper` and `lower` case.
```MATLAB
>> isstrprop(arr4, 'digit')
ans = 1×14 logical array
     0     0     0     0     0     0     0     0     0     0     1     1     1     0
```

**Check by whole**

This kind of `is` functions check the arrays in holistic, and return a single boolean value.

`ischar(array)` returns logical true if the vector argument is of `char`(expressed by `'...'`); `isstring(array)`, similarly, for `string`(expressed by `"..."`).

`isStringScalar(array)` returns logical ture if `array` is a single string scalar(size of `1 x 1`).
```MATLAB
>> isStringScalar(arr4)
ans =
  logical
   1
>> isStringScalar(arr3)
ans =
  logical
   0
```

**Checking Inclusion**

This kind of functions are not `is` functions, but they also return boolean value.

`contains(array, substring)` return `1` if `substring` is a substring of `array`.
```MATLAB
>> contains(arr4, 'e')
ans =
  logical
   1
```

`startsWith(array, prefix)` return `1` if `array` starts with `prefix`:
```MATLAB
>> startsWith(arr4, "d")
ans =
  logical
   1
```
and `endsWith(array, suffix)` do the similar thing from the end.


## Converting Between Text and Number Types

Convert types is really useful for processing data.

MATLAB has several functions that convert numbers to strings or character vectors and vice versa. But, before all of that, please note that this part is different from the functions such as `char()` and `double()` that convert characters to ASCII codes and vice versa. The functions introduced now is to change the types.

This kind of functions all with name of `...2...` as "two" read like "to". 

To convert numebers to texts(mostly `string`), we can just use `string()`:
```MATLAB
>> string(342)
ans = 
    "342"
>> char(342)
ans =
    'Ŗ'
```
Note that `char()` is to convert a number to the character of that ASCII.

To convert texts to numbers, `str2double()` changes the number texts into `double`:
```MATLAB
>> str2double("35463")
ans =
       35463
```

One more function is `str2num(array)`, which changes arrays into a vector, and if there are any blanks in `array`, the output vector would be split:
```MATLAB
>> str2num('2 545 7')
ans = 1×3
     2     545     7
```