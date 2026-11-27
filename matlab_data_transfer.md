# Data Transfer

In this chapter, we foucus on how MATLAB interchanges data with external environment. MATLAB software has functions that can read and write data from different file types.

## Using MAT-files for variables

Besides the functions that manipulate data files, MATLAB has functions that allow reading variables from and saving variables to files. These files are called MAT-files, with the extension `.mat`. Variables can be written to MAT-files, appended to them, and read from them.

### Writing Variables to a File. 

We can save the variables in current workspace by `save name`, where `name` is the name of the `.mat` document. After executing this command, a new `.mat` document involving all variables is created at the path. 
```MATLAB
>> who
Your variables are:
ans       cat1      cat1_ca   height    names     players   subjects  weight
>> save name
>> ls
tryingmat.mat
```
We can see the variables of `name.mat` by `who -file name.mat`, and inspect the content of `name.mat` in detail by `open name.mat`. 
```MATLAB
>> open tryingmat.mat
ans = 
  struct with fields:

         ans: [3×1 table]
        cat1: [Phys    Math    Phi    Phi    Math    Phys    Phi    Phys    Math]
     cat1_ca: {3×1 cell}
      height: [3×1 double]
       names: ["Ben"    "LeBron"    "Jayson"]
     players: [3×2 table]
    subjects: ["Phys"    "Math"    "Phi"    "Phi"    "Math"    "Phys"    "Phi"    "Phys"    "Math"]
      weight: [3×1 double]
>> who -file tryingmat.mat

Your variables are:

ans       cat1      cat1_ca   height    names     players   subjects  weight    
```

### Appending Variables to a MAT-File

To append a new variable into an established file can be accomplished by `-append` option. If we have a new variable `var` and a `.mat` file `name.mat`, then we can append `var` to the file by `save -append name var`:
```MATLAB
>> cons = 2.36324
cons =
    2.3632
>> save -append tryingmat.mat cons
>> who -file tryingmat.mat

Your variables are:

ans       cat1      cat1_ca   cons      height    names     players   subjects  weight  
```
Without specifying variable(s), just `save –append` would add all variables from the base workspace to the file.

### Reading From a MAT-file

`load` function can be used to read from different types of files. If we have a file called `name`, regardless of extension, we can load all variables from the file to the workspace by `load name`. Or, if we just want a specific variable `var` from `name`, we can do that by `load name var`.


## Writing Spreadsheet Files

For `.txt`, `.csv`, `.dat`, `.xls` and `.xlsx` documents of name `name`, we can read the matrix of type `double` by `readmatrix('name')`. This function skips header automatically, and recognise the separater. 

In detail, if you want to read a specific range of `.xlsx` or `.xls` documents, you can use `readmatrix('name.ext', 'Sheet', m, 'Range', 'mm:mm')`. 

For the missing values, `readmatrix()` would turn them into `NaN`, and we can use `isnan()` or `rmmissing()` to clean them. We can also treat specific strings as missing values by `readmatrix('data.csv', 'TreatAsMissing', {'string'})`. Note that this function cannot deal with texts, and once meet, the texts would be regarded as `NaN`.


## Lower-Level File I/O Functions

The previous functions work as long as the data in the file are regular, or the same kind of data on every line and in the same format on every line. MATLAB provides some lower-level functions that can access the files in detail.

In general, the steps of accessing files involve:
1. Open the file and get the permission
2. Read from the file, write to the file, or append to the file
3. Close the file

### Opening and Closing a File

`fopen()` function is used to open the files. The general syntax is `fid = fopen('filename', 'permission')`. `fid` is a variable that stores the file identifier(it can be named anything), and `permission` includes:
- `r`: read only
- `w`: writing
- `a`: appending

```MATLAB
>> file1 = fopen('testing3.dat', 'r')
file1 =
     3
```
The file identifiers start form `3`. If the file do not open successfully, then `-1` is returned to `fid`.

`fclose()` function is used to close the files. `0` would be returned if the file is closed successfully:
```MATLAB
>> clofile1 = fclose(file1)
clofile1 =
     0
```
and we can use `fclose('all')` to close all files.

The following is a template of files processing:
```MATLAB
fid = fopen('filename', 'permission');
if fid == -1
    disp('File open not successful');
else
    % do something with the file!
    
    closeresult = fclose(fid);
    if closeresult == 0
        disp('File close successful');
    else
        disp('File close not successful');
    end
end
```

### Reading From File Using `fgetl`

There are more lower-level functions that read from files. 

`fgetl()` and `fgets()` functions read text fro ma file one line at a time, and the differnce is that `fgets()` keeps the newline character `\n` it there is one at the end, whreas `fgetl()` gets rid of it. Both of these functions require first opening the file, and then closing it when finished.
```MATLAB
>>  file1 = fopen('testing3.dat', 'r')
file1 =
     3
>> aline = fgetl(file1)
aline =
    '-2,6,0,3,5'
```
After the lines are read, we can use the text manipulation functions to process the data. 

As `fgets()` reads only one line, it is normally placed in a loop that keeps going until the end of the file is reached. Function `feof()` returns logical true if the end of the file has been reached. 

A general algorithm for reading from a file into character vectors would be:
-Attempt to open the file
  - Check to ensure the file open was successful.
- If opened, loop until there is no more data
  - For each line in the file:
    - read it into a character vector
    - manipulate the data
- Attempt to close the file
  - Check to make sure the file close was successful.

```MATLAB
fid = fopen('filename', 'permission');
if fid == -1
    disp('File open not successful')
else
    % 1. read the first line
    aline = fgetl(fid); 
    
    % 2. once not -1, then not in the end
    while aline ~= -1 
        % --- process the string read ---
        
        % 3. read the next line
        aline = fgetl(fid); 
    end
    
    closeresult = fclose(fid);
    % ... check whether close successfully ...
end
```

### Writing and Appending to Files

There are also some lower-level functions that can write to files. 

We use `fprintf()` function to write to and append to a file, which we have known that it can print. If we have a file identifier `fid`, then we can write `var` to the document of `fid` by `fprintf(fid, 'string', var)`:


