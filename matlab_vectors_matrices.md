# MATLAB Vectors and Matrices

## Vectors and Matrices

Both vectors and matrices are used to store sets of values with the same type. The core of MATLAB is "Everything is a matrix". 

To see this, a scalar is actually a matrix of dimension `1 * 1`. A vector is can be either a row vector of dimension `1 * n` or a column vector of dimension `n * 1`. 

### Creating Row Vectors

A row vector can be created by using `[]`:
```MATLAB
>> v = [1 2 3]
v = 1×3
     1	2
```
We can also use *colon operator* to create vectors iteratedly. The syntax is `v = n:m:k`, where `n` and `k` are the starting and ending point, and `m` are the steps. The last number of the vector must be boundey by or equal to `k`
```MATLAB
>> v2 = 10:-3:0
v2 = 1×4
     10     7     4     1
```
Or, the *linspace* function `linspace(x,y,n)` can also generate a vector from `x` to `y` where `[x,y]` are partitioned into `n` parts, and the elements are the sections:
```MATLAB
>> v3 = linspace(-3, 9, 3)
v3 = 1×3
     -3     3     9
```
Lastly, the *logspace* function `logspace(x,y,n)` creates a vector with `n` values in the inclusive range from `10^x` to `10^y`:
```MATLAB
>> v4 = logspace(1,4,5)
v4 = 1×5
1.0e+04
     0.0010     0.0056     0.0316     0.1778     1.0000
```
If we have two vectors `v2` and `v3`, we can directly create a new vector by connecting `[v2 v3]`:
```MATLAB
>> v5 = [v3 v4]
v5 = 1×8
1.0e+04
     -0.0003     0.0003     0.0009     0.0010     0.0056     0.0316     0.1778     1.0000
```

**Referring to and Modifying Elements**

Unlike most of the programming language, the index of vectors start from `0`. If a vector is named `v`, we can refer the i-th element by `v(i)`. Or we can slice the vector from the i-th to j-th by `v(i:j)`:
```MATLAB
>> v6 = v5(2:4)
v6 = 1×3
     3     9     10
>> d = v6(2)
d =
     9
```
Furthermore, we can use another vector to slice an established by treating the element as the index:
```MATLAB
>> v7 = v5([1 4 7])
v7 = 1×3
1.0e+03
     -0.0030     0.0100     1.7783
```
where `v7` is consists of the first, fourth and seventh element of `v5`.

We can modify the i-th element of a vector `v` directly by `v(i)= ..`, and we can add a new element by `v(k) = ..` where `k` is larger than the original length of `v`.
```MATLAB
>> v7(1) = 5
v7 = 1×3
1.0e+03
     0.0050     0.0100     1.7783
>> v7(4) = 9
v7 = 1×4
1.0e+03
     0.0050     0.0100     1.7783     0.0090
```
If `k` is greater than the original length for more than 1, then the intermediate elements is assigned `0` automatically.

### Creating Column Vectors

Column vectors can be created by `[]` and separated by semicolons `;`
```MATLAB
>> w1 = [1;4;6]
w1 = 3×1
     1
     4
     6
```
There are no such functions for column vector as that for row, but we can convert the two types of vector by transpose `.'`:
```MATLAB
>> w11=w1.'
w11 = 1×3
     1     4     6
>> w12 = w11.'
w12 = 3×1
     1
     4
     6
```

### Creating Matrix Variables

A matrix is essentially combine row and column vector:
```MATLAB
>> m1 = [2 5 6 ; 9 0 2]
m1 = 2×3
     2     5     6
     9     0     2
```
Note that there must always be the same number of valus in each row and each column of a matrix.

We can apply all functions of row vectors on creating matrices:
```MATLAB
>> m2 = [1:3:10;-10:3:0]
m2 = 2×4
       1      4      7     10
     -10     -7     -4     -1
```

A random $n\times m$ matrix can be created by `rand([x, y], n, m)` where all the elements are random number between `x` and `y`
```MATLAB
>> m3 = randi([0,10], 3,4)
m3 = 3×4
     8     10      3     10
     9      6      6      1
     1      1     10     10
```

**Referring to and Modifying Matrix Elements**

To refer to an element in the `i`-th row and `j`-th column, we can use `m(i, j)`:
```MATLAB
>> a23 = m3(2,3)
a23 =
     6
```
and we can use `m(i:j, k:l)` to extract the submartrix:
```MATLAB
>> m4 = m3(1:2, 2:3)
m4 = 2×2
     10     3
      6     6
```
Or `m(i, :)` to extract the whole `i`-th row, and `m(:, j)` to extract the whole `j`-th column
```MATLAB
vm2 = 1×4
9	6	6	1
```

Similar to vectors, we can modify the element by `m(i,j)=..`
```MATLAB
>> m4(2,1)=3
m4 = 2×2
     10     3
      3     6
```
We can also modify a whole row or column by `:`:
```MATLAB
>> m3(1:3, 2) = [5:2:9]
m3 = 3×4
     8     5      3     10
     9     7      6      1
     1     9     10     10
```
and so the submatrix
```MATLAB
>> m3(1:2, 2:3) = [4 6; 10 11]
m3 = 3×4
     8      4      6     10
     9     10     11      1
     1      9     10     10
```

We can also create a $m \times n$ martrix with all zero elements by `zeros(m, n)`
```MATLAB
>> m5 = zeros(2, 2)
m5 = 2×2
     0     0
     0     0
```

### Dimensions

The `length()`, `size()` and `numel()` functions are used to find the dimensions of vectors and martices:
```MATLAB
>> length(v3)
ans =
     3
>> size(m3)
ans = 1×2
     3     4
>> numel(m3)
ans =
    12
```
where `numel()` return the number of elements. A syntax candy here is that we can assign the size of matrices to constant by `[a, b] = size(..)`:
```MATLAB
>> [a, b] = size(m3)
a =
     3
b =
     4
```

MATLAB has a built-in expression `end` that can be used to refer to the last element in a vector or the last row/column in a matrix:
```MATLAB
>> f = v3(end)
f =
     9
>> v8 = m3(end, :)
v8 = 1×4
     1     9     10     10
```

**Changing Dimensions**

`reshape(M, m, n)` function reshapes `M` into `m*n` by order from up to down and left to right of the original martrix:
```MATLAB
>> reshape(m3, 4, 3)
ans = 4×3
     8     10     10
     9      9     10
     1      5      1
     4     11     10
```
Note that the number of elements must be remained.

**Flip and Rotate**

We can also flip and rotate the martrices by:
- `flipir(M)`: flip left-right
- `flipud(M)`: flip up-down
- `rot90(A)`: rotate $90^{\circ}$ counterclockwise. An advanced version is `rot90(A, k)` for `k` integer, which rotate `k` $90^{\circ}$.

**Replicate**

- `repmat(M, m, n)`: replicate `M` by `m` times in row and `n` times in column

    ```MATLAB
    >> repmat(m4, 3, 2)
    ans = 6×4
        10     3     10     3
        3     6      3     6
        10     3     10     3
        3     6      3     6
        10     3     10     3
        3     6      3     6
    ```

- `repelem(M, m, n)`: replicate each element in `M` by `m` times in row and `n` times in column

    ```MATLAB
    >> repelem(m4, 3, 2)
    ans = 6×4
        10     10     3     3
        10     10     3     3
        10     10     3     3
        3      3     6     6
        3      3     6     6
        3      3     6     6
    ```

### Empty Vectors

An empty vector, which is a vector that stores no values, can be created by `[]`
```MATLAB
>> vem = []
vem =
     []
```
Values can be added to an empty vector by concatenating, or adding values to the existing empty vectors:
```MATLAB
>> vem = [vem 5]
vem =
     5
>> vem = [vem 7]
vem = 1×2
     5     7
```

An important usage of the empty vector is to delete elements of established vectors or matrices.
```MATLAB
>> v3(3) = []
v3 = 1×2
     -3     3
```
Note that we can only delte the whole row or column of a matrix
```MATLAB
>> m2
m2 = 2×4
       1      4      7     10
     -10     -7     -4     -1
>> m2(:, 2) = []
m2 = 2×3
       1      7     10
     -10     -4     -1
>> m2(1, 2:3) = []
A null assignment can have only one non-colon index.
```

### Higher-dimensional Matrices

We can also construct higher-dimensional matrices in MATLAB of size $m \times n \times k$. Taking 3-dimensional matrices as an example, we cannot explicitly write a 3-dimensional matrix, but we can do so by other ways.

A 3-dimensional matrix can be referred to by `M(i, j, k)` which is the `i`-th row, `j`-th column, and `k`-th layer element of `M`. 

A 3d matrix with all zero elements of size $i \times j \times k$ can be created by `zeros(i,j,k)`
```MATLAB
>> m6 = zeros(3,3,2)
m6(:,:,1) =

     0     0     0
     0     0     0
     0     0     0
m6(:,:,2) =
     0     0     0
     0     0     0
     0     0     0
```
where `(:,:,k)` is the `k`-th layer. Then, if we have `k` $i \times j$ matrices, we can add them as the layers by `M(:, :, l) = ... `:
```MATLAB
>> m61 = randi([0,10], 3, 3)
m61 = 3×3
     10      1      8
      5      4     10
      8     10      7
>> m62 = randi([0,10], 3, 3)
m62 = 3×3
      0     7     4
      9     8     7
     10     8     1

>> m6(:,:,1)=m61
m6(:,:,1) =

    10     1     8
     5     4    10
     8    10     7
m6(:,:,2) =
     0     0     0
     0     0     0
     0     0     0

>> m6(:,:,2) = m62
m6(:,:,1) =

    10     1     8
     5     4    10
     8    10     7
m6(:,:,2) =
     0     7     4
     9     8     7
    10     8     1
```

## Vectors and Matrices as Function Arguments

The core idea of MATLAB is vectorization, which mean the vectors and matrices can be processed by the built-in functions as a holistic object.

For instance, `sign()` function returns the sign of a number, but it can also return a matrix with the sign of respective elements of the input matrix:
```MATLAB
>> m1 = [-5:2:5 ; 10:-4:-11]
m1 = 2×6
     -5     -3     -1      1      3       5
     10      6      2     -2     -6     -10
>> m2 = sign(m1)
m2 = 2×6
     -1     -1     -1      1      1      1
      1      1      1     -1     -1     -1
```
and so `abs()` function which returns the absolute values:
```MATLAB
>> m3 = abs(m1)
m3 = 2×6
      5     3     1     1     3      5
     10     6     2     2     6     10
```

```MATLAB
>> v1 = [-2:4:10]
v1 = 1×4
     -2     2     6     10
```

There are some functions that are written specifically to operate on vectors:
- `min()`: returns the minimum value of a vector
- `max()`
- `sum()`: returns the sum of all element of a vector
- `prod()`: returns the product of all element of a vector
```MATLAB
>> min(v1)
ans =
    -2
>> max(v1)
ans =
    10
>> sum(v1)
ans =
    16
>> prod(v1)
ans =
  -240
```
All of the above functions can also be applied on column vectors.

For matrices, instead, the above functions would return a row function that each element is exactly the result of applying the functions to the corresponding column vector:
```MATLAB
>> min(m3)
ans = 1×6
     5     3     1     1     3     5
>> max(m3)
ans = 1×6
     10     6     2     2     6     10
>> sum(m3)
ans = 1×6
     15     9     3     3     9     15
>> prod(m3)
ans = 1×6
     50     18     2     2     18     50
```
Thus, we can apply the functions twice to a matrix to find the desired result of the matrix:
```MATLAB
>> prod(prod(m3))
ans =
     3240000
```

### Cumulative Functions

- `cumsum()`: For a vector of size $1\times m$, it returns a $1\times m$ vector that the $i$-th element is the sum of the first $i$ elements of the input vector
     ```MATLAB
     >> v1
     v1 = 1×4
          -2     2     6     10
     >> cumsum(v1)
     ans = 1×4
          -2     0     6     16
     ```
- `cumpord`: similar to the previous one but the product of the first $i$ element
     ```MATLAB
     >> cumprod(v1)
     ans = 1×4
          -2     -4     -24     -240
     ```
- `cummax` and `cummin`

Note that the above functions can also be applied on matrices, where also the culomn vectors are applied first.

The above functions execute from left to right or from up to down, we can add a parameter `reverse` to reverse the order:
```MATLAB
>> cumsum(v1, 'reverse')
ans = 1×4
     16     18     16     10
>> cumprod(v1, 'reverse')
ans = 1×4
     -240     120     60     10
```

### `diff`

`diff()` function returns a vector that each element is the difference between consecutive elements ($a_{i+1}-a_{i}$) in the input vector, or a matrix that each element is the difference between consecutive elements in the corresponding column of the input matrix
```MATLAB
>> v3 = [-5 -3 12 -2 4]
v3 = 1×5
     -5     -3     12     -2     4
>> diff(v3)
ans = 1×4
     2     15     -14     6

>> m4 = randi([-10, 10], 3, 3)
m4 = 3×3
      7      9     -5
      9      3      1
     -8     -8     10
>> diff(m4)
ans = 2×3
       2      -6     6
     -17     -11     9
```


## Scalar and Array Operations on Vectors and Matrices

Numerical operations can be donw on entire vectors or matrices.

### Scalar Operations

For a vector `vec` or a matrix `mat`, and a scalar $k$, we can produce a new vector with each element the $k$ times of the original one by `k * vec` and `k * mat`, which is so called scalar multiplication:
```MATLAB
>> v1
v1 = 1×4
     -2     2     6     10
>> m1
m1 = 2×6
     -5     -3     -1      1      3       5
     10      6      2     -2     -6     -10

>> 3 * v1
ans = 1×4
     -6     6     18     30
>> 5 * m1
ans = 2×6
     -25     -15     -5       5      15      25
      50      30     10     -10     -30     -50
```

### Vector Operations

Two vectors or matrices of the same size can be added or subtracted:
```MATLAB
>>  v4 = randi([-10,10], 1, 4)
v4 = 1×4
     0     6     -8     -2
>> v1 + v4
ans = 1×4
     -2     8     -2     8

>> m5 = randi([-10, 10], 3, 3)
m5 = 3×3
      9       3     9
      6     -10     4
     10       7     5
>> m4 - m5
ans = 3×3
      -2       6     -14
       3      13      -3
     -18     -15       5
```

`*` is the vectors and matrices multiplications
```MATLAB
>> m6 = randi([-5,5], 2, 2)
m6 = 2×2
      3      2
     -1     -4
>> m7 = randi([-5,5], 2, 2)
m7 = 2×2
      2     -2
     -5     -5

>> m6 * m7
ans = 2×2
     -4     -16
     18      22
```
Note that the size of the vectors and matrices should be legal to the operations.

And, if we have matrices `A` and `b`, we can find `x` such that $Ax = b$ by `A \ b` which is equivalent to $A^{-1}b$
```MATLAB
>> m6 / m7
ans = 2×2
     0.2500     -0.5000
     0.7500      0.5000
```
We can compute the $n$-power of a square matrix by `A ^ n` which is equivalent to `A * A *...(n) * A`
```MATLAB
ans = 2×2
23	22
-11	-54
```

### Array Operations

MATLAB also provides the function for the operations of elements of matrices:
- `A .* B` array multiplication: returns a martrix that each element is the product of the corresponding element of `A` and `B`

     ```MATLAB
     >> m6 .* m7
     ans = 2×2
          6     -4
          5     20
     ```

- `A ./ B` array division: returns a martrix that each element is the quotient of the corresponding element of `A` and `B`

     ```MATLAB
     >> m6 ./ m7
     ans = 2×2
          1.5000     -1.0000
          0.2000      0.8000
     ```

- `A .^ k`: returns a matrix that each element is the `k`-power of the corresponding element of `A`

     ```MATLAB
     >> m6 .^ 3
     ans = 2×2
          27       8
          -1     -64
     ```

## Logical Vectors

### Relational Expressions with Vectors and Matrices

For an established vector `v5`, we can return a vector consists of boolean numbers(`1` and `0`) by logical expression about the vector. Let say we have
```MATLAB
>> v5 = randi([-10,10], 1, 6)
v5 = 1×6
     -8     7     4     -4     9     -10
```
We can inspect which places satisfy the logical expression, let say `a_i > 0`, by define a new vector with `v5 > 0`
```MATLAB
>> v5_g0 = v5 > 0
v5_g0 = 1×6 logical array
     0     1     1     0     1     0
```
And, the type of the new vector is `logical`:
```MATLAB
>> class(v5_g0)
ans =
    'logical'
>> class(v5)
ans =
    'double'
```
But if you directly create a vector consists of `1` and `0` by typing, it is still in `double`.

Note that the numerical operations can still be applied on the new vector. We can also return the number of elements in `v5` that satisfy the expression by `sum()`
```MATLAB
>> sum(v5_g0)
ans =
     3
```

To create a vector or matrix of all logical `1`s or `0`s, the functions `true(m,n)` and `false(m,n)` where `(m,n)` is the size of the vector of matrix:
```MATLAB
>> m8 = true(2,3)
m8 = 2×3 logical array
     1     1     1
     1     1     1
>> v6 = false(4, 1)
v6 = 4×1 logical array
     0
     0
     0
     0
```
where they are in `logical` type
```MATLAB
>> class(m8)
ans =
    'logical'
```

Note that functions `zeros(m,n)` and `ones(m,n)` can create a matrix consists of `0` and `1`, but they are in `double`. We can add a parameter `'logical'` to transform them into `'logical'`
```MATLAB
>> m9 = ones(3,2, 'logical')
m9 = 3×2 logical array
     1     1
     1     1
     1     1
```
Or we can use `logical()` function:
```MATLAB
>> v9 = logical([1 0 0 1 1])
v9 = 1×5 logical array
     1     0     0     1     1
```
In fact, we can transform them to any available types by the parameter.

### Logical Built-in Functions

There are some built-in functions in MATLAB, which are useful in conjunction with `logical` vectors or matrices.

- `any()`: it is similar to the existential quantifier, that if at least one of the element in a `logical` vector or matrix is true(`1`), then `1` is returned

     ```MATLAB
     >> any(v5_g0)
     ans =
       logical
       1
     ```

- `all()`: it is similar to the universal quantifier, that if all of the element in a `logical` vector or matrix is true(`1`), then `1` is returned

     ```MATLAB
     >> all(v5_g0)
     ans =
       logical
       0
     >> all(true(1,2))
       ans =
       logical
       1
     ```

- `find( P(vec) )`: let `P` be a predicate of vector `vec`, `find()` function return a vector of the indices with respect to the element in `vec` that satisfy `P`

     ```MATLAB
     >> v5
     v5 = 1×6
          -8     7     4     -4     9     -10
     >> find(v5>0)
     ans = 1×3
          2     3     5

     >> find(v5 > 10)
     ans =
       1×0 empty double row vector
     ```

- `isequal(vec1, vec2)`: is to return a `logical` value that whether the two vectors are identical

     ```MATLAB
     >> isequal(v5, v5)
     ans =
       logical
       1
     >> v6 = randi([-10,10], 1, 6)
     v6 = 1×6
          -1     -2     6     6     -7     0
     >> isequal(v5, v6)
     ans =
          logical
          0
     ```

     It is equivalent to `all(vec1 == vec2)`, but this function return an error if the dimension does not match, whereas `isequal()` just return `0`.

**Deleting elements by `find`**

We can delete elements in mass by `find()`. Let say we have
```MATLAB
>> v7 = [11 -5 33 2 8 -4 25]
v7 = 1×7
     11     -5     33     2     8     -4     25
```
We can delelet all elements that satisfy a predicate, let say `a_i < 0`, in `v7` by
```MATLAB
>> neg = find(v7 < 0)
neg = 1×2
     2     6
>> v7(neg) = []
v7 = 1×5
     11     33     2     8     25
```
where `neg = find(v7 < 0)` returns a vector of indices of `v7` that the element is less than $0$, and `v7(neg) = []` delete them by the empty vector. The above operations can be applied to matrices in a similar way.

Or in advanced, we can write
```MATLAB
>> vec = [11 -5 33 2 8 -4 25]
vec = 1×7
     11     -5     33     2     8     -4     25
>> vec(vec < 0) = []
vec = 1×5
     11     33     2     8     25
```

### Logical Operators with Vectors and Matrices

Recall that we have `||` and `&&` to combine the logical expression and give a boolean value. For vectors and matrices, we can use `|` and `&` to compare two objects. If we have `logical` matrices `Mat1` and `Mat2`, then `Mat1 | Mat2` returns a matrix that each element is the boolean value of `Mat1(i,j) || Mat2(i,j)`
```MATLAB
>> v9 = logical([1 0 0 1 1])
v9 = 1×5 logical array
     1     0     0     1     1
>> v10 = logical([0 1 0 0 1])
v10 = 1×5 logical array
     0     1     0     0     1
>> v9 | v10
ans = 1×5 logical array
     1     1     0     1     1
>> v9 & v10
ans = 1×5 logical array
     0     0     0     0     1
```


## Matrix Multiplication

We have mentioned that the matrix or vector multiplication is denoted by `*`. 

One must note that two matrices can be mulitpled when their size match: for matrices $[A]_{m \times n}$ and $[B]_{n \times p}$, the product matrix $[C]$ is of size $m \times p$ and each element is 
$$c_{ij} = \sum_{k=1}^n a_{ik}\cdot b_{kj}$$
```MATLAB
>> m10 = randi([-10,10], 3,4)
m10 = 3×4
     -1      5      3      0
      3     -5     -7     10
      4      4     -8     -3

>> m11 = randi([-10,10], 4, 2)
m11 = 4×2
      2      0
     -6      4
      5      8
     -5     10

>> m10 * m11
ans = 3×2
     -17      44
     -49      24
     -41     -78
```
If the sizes do not match, the kernel returns:
```MATLAB
>> m7
m7 = 2×2
      2     -2
     -5     -5
>> m10 * m7
Error using  * 
Incorrect dimensions for matrix multiplication. Check that the number of columns in the first matrix matches the number of rows in the second matrix. To operate on each element of the matrix individually, use TIMES (.*) for elementwise multiplication.
```

### Vectors Multiplication

We know that there are two type of the most common multiplications for vector: dot/inner product and cross/outer product.

**Inner Product**

For vectors $x = (x_1,x_2,\ldots, x_n)$ and $y = (y_1, y_2,\ldots, y_n)$, the inner product is defined as $x \cdot y = \sum_{i=1}^n x_i \cdot y_i$.

In MATLAB, the inner product is just martrices multiplication for a row vector and a column vector so that we need to convert one of the vectors into column form, and the result is a scalar, or a $1 \time 1$ matrix in MATLAB
```MATLAB
>> v10 = randi([-10,10], 1, 4)
v10 = 1×4
     1     -8     -7     -5
>> v11 = randi([-10,10], 4, 1)
v11 = 4×1
      7
     -5
      7
     -5
>> v10 * v11
ans =
    23
```
Note that the inner product in MATLAB is not commutative since it is basically a matrices multiplication:
```MATLAB
>> v11 * v10
ans = 4×4
      7     -56     -49     -35
     -5      40      35      25
      7     -56     -49     -35
     -5      40      35      25
```
In general, if we have two row vectors or column vectors `vec1` and `vec2`, we can calculate the inner product by transposing one of them: `vec1 * vec2.'`.

**Cross Product**

The cross product $x \tims y$ for vectors $x$ and $y$ is defined only when both of them have three elements, and as the form:
$$x \times y = (x_2y_3 - x_3 y_2, x_3 y_1 - x_1 y_3, x_1 y_2 - x_2 y_1)$$
In MATLAB, it is established by a built-in function `cross(x, y)`:
```MATLAB
>> v12 = randi([-10,10],1,3)
v12 = 1×3
     9     -3     -6
>> v13 = randi([-10,10], 1, 3)
v13 = 1×3
     -5     2     -1
>> cross(v12, v13)
ans = 1×3
     15     39     3
```
Note that we can also use `cross()` for both row and column vectors, and the result vector is still of the original form:
```MATLAB
>> cross(v12.', v13.')
ans = 3×1
     15
     39
      3
```
If you execute a cross produt of two vectors with different shape, the result vector is in row by default
```MATLAB
>> cross(v12, v13.')
ans = 1×3
     15     39     3
>> cross(v12.', v13)
ans = 1×3
     15     39     3
```

## Exercise

**30.**
```MATLAB
>> x = linspace(-pi, pi, 20)

x = 1×20
     -3.1416     -2.8109     -2.4802     -2.1495     -1.8188     -1.4881     -1.1574     -0.8267     -0.4960     -0.1653     0.1653     0.4960     0.8267	⋯
     Display all 20 columns

>> y = sin(x)

y = 1×20
     -0.0000     -0.3247     -0.6142     -0.8372     -0.9694     -0.9966     -0.9158     -0.7357     -0.4759     -0.1646     0.1646     0.4759     0.7357	⋯
     Display all 20 columns

```

