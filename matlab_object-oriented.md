# Introduction to Object-Oriented Programming and Graphics

Most programming languages are either procedural or object-oriented. Procedural programs are comprised of functions, each of which performs a task. Object-oriented programs use classes, which contain both data and functions to manipulate the data. Hybrid languages can utilize both of these programming paradigms.

*Procedural-oriented* programs are comprised of functions, each of which performs a task, and the functions process the data. *Object-oriented* programs use classes, which contain both data and functions to manipulate the data.

## Object-oriented Programming

Built-in data types have certain capabilities associated with them. For example, we can perform mathematical operations such as adding and dividing with number types such as double. When a variable is created that stores a value of a particular type, operations can then be performed that are suitable for that type.

*Abstract data types* are data types that are defined by both data and operational capabilities. In MATLAB, these are called *classes*. Classes define both the data and the functions that manipulate the data. Once a class has been defined, *objects* can be created of the class. 

To define a class, both data
- *Properties*: the data in the class
- *Methods*: the functions that manipulate the data in the class
- *Objects*: the things created based on the class

Overall, class is a template of creating objects.


## Using Objects with Graphics and Plot Propreties

MATLAB uses graphics in all of its figures. All figures consist of *graphics objects*, each of which is referenced using an *object handle*. The object handles store objects, which are derived from a superclass called *handle*. 

Graphic objects include *primitive objects*, which are basic building blocks of plot, as well as the axes used to orient the obejcts. The graphics primitives include object such as lines and text. 

The graphics in MATLAB is also a chain of hierarchy:
1. *Root object*: is the computer screen, which could be called by the function `groot`.
2. Figure Window, its parent is root.
3. Axes: the region for plotting in the window, its parent is figure.
4. Primitive objects: the line, text, graphs that being plotted.

### Objects and Properties

A figure window is an object; the data in objects are stored in properties. 

We can call a new blank Figure Window by `figure` function.
```MATLAB
>> figure
```
![A blank Figure Window](pictures/figure.png)
But we cannot edit this new window. Instead, we can assign the object handle `figure` to a variable:
```MATLAB
>> f = figure
f = 

  Figure (1) with properties:

      Number: 1
        Name: ''
       Color: [0.1294 0.1294 0.1294]
    Position: [338 144 859 517]
       Units: 'pixels'

  Show all properties
```
and a new blank figure window called `Figure 1` is created. 

We can now edit the window by dot operators in the command window. For example:
```MATLAB
>> f.Name = 'Trying Figure'
f = 
  Figure (1: Trying Figure) with properties:

      Number: 1
        Name: 'Trying Figure'
       Color: [0.1294 0.1294 0.1294]
    Position: [1 1 1536 650]
       Units: 'pixels'

  Show all properties
>> 
```
The title is changed to `'Trying Figure'` by `f.Name = '...'`. There are a lot of features of the windows that could be editted. We can see them by `properties(f)`.
```MATLAB
>> properties(f)
Properties for class matlab.ui.Figure:
    Position
    OuterPosition
    InnerPosition
    Units
    Visible
    Color
    CloseRequestFcn
    CurrentAxes
    CurrentCharacter
    CurrentObject
    CurrentPoint
    SelectionType
    SizeChangedFcn
    FileName
    IntegerHandle
    NextPlot
    Alphamap
    Colormap
    WindowButtonDownFcn
    WindowButtonUpFcn
    WindowButtonMotionFcn
    WindowScrollWheelFcn
    WindowKeyPressFcn
    WindowKeyReleaseFcn
    MenuBar
    ToolBar
    Pointer
    PointerShapeCData
    PointerShapeHotSpot
    Name
    NumberTitle
    Icon
    Number
    Children
    Parent
    HandleVisibility
    ButtonDownFcn
    ContextMenu
    BusyAction
    BeingDeleted
    Interruptible
    CreateFcn
    DeleteFcn
    Type
    Tag
    UserData
    Clipping
    Scrollable
    WindowStyle
    WindowState
    DockControls
    Resize
    PaperPosition
    PaperPositionMode
    PaperSize
    PaperType
    PaperUnits
    PaperOrientation
    KeyPressFcn
    KeyReleaseFcn
    Theme
    ThemeMode
    ThemeChangedFcn
    AutoResizeChildren
```

We can see all the current status of a figure window by `get(f)`.

After creating a new figure window, we can now plot something as usual:
```MATLAB
>> x = linspace(0, 2*pi, 100)
x = 1×100
     0     0.0635     0.1269     0.1904     0.2539     0.3173     0.3808     0.4443     0.5077     0.5712     0.6347	⋯
     Display all 100 columns
>> plot(x, sin(x))
```
![Plotting in Figure Window](pictures/figure_plot.png)


## User-defined Classes and Objects

If is also possible for users to define classes and then create or instantiate objects of those classes.

### Class Defnitions

To create a new class, we need to new `.m` document. And, classes are defined by `classdef name`, where `name` is the name of the class and it must be same to the name of the `.m` document.

The general structure of a class is as follow:
```MATLAB
classdef ClassName

    % Properties
    properties
        prop1
        prop2
    end
    
    % Method
    methods
        % Constructor Function
        function obj = ClassName(val1, val2)
            obj.prop1 = val1;
            obj.prop2 = val2;
        end

        % Other methods that operate on properties
    end
end
```
Within the `classdef` block, there are blocks for *properties* and *methods*. 

In the properties block, the names of all properties are given. It is also possible to assign default values for the properties using the assignment operator; if this is not done, MATLAB initializes each to the empty vector.

The constructor function must have the same name as the class. It only returns one output argument, which is the initialized object. If no constructor function is defined, MATLAB creates one that uses the default values given in the properties definition, if any, or empty vectors if not. 

Within the constructor functions, we can use `nargin`(number of arguments input) to count the number of inputs. 

This is an example of classes which define two-dimensional vectors:
```MATLAB
classdef Vector2D
    
    properties
        % x, y coordinates of vectors
        % The two properties must be of size 1 * 1 and in type double, and the default value is 0
        x (1,1) double {mustBeReal} = 0;
        y (1,1) double {mustBeReal} = 0;
    end
    
    methods
        function obj = Vector2D(x_val, y_val)

            arguments  % the restriction of the inputs
                x_val (1,1) double = 0
                y_val (1,1) double = 0
            end
            % Assigning the values to the properties x and y
            obj.x = x_val;
            obj.y = y_val;
        end
        
        % Magnitude of the vectors
        function mag = getMagnitude(obj)
            mag = sqrt(obj.x^2 + obj.y^2);
        end
        
        % Addition of the vectors
        function newVector = add(obj, otherVector)  % Given two vectors

            new_x = obj.x + otherVector.x;
            new_y = obj.y + otherVector.y;
            
            % return a new vector
            newVector = Vector2D(new_x, new_y);
        end
        
        % Print the result
        function disp(obj)
            % Show the components of a vector
            fprintf('二維向量: (%.2f, %.2f)\n', obj.x, obj.y);
        end
    end
end
```
Then, we can use define a new vectors:
```MATLAB
>> v1 = Vector2D(3, 4)
v1 = 
Two-dimensional Vectors: (3.00, 4.00)

>> whos
  Name      Size            Bytes  Class       Attributes

  ans       1x1                16  Vector2D              
  v1        1x1                16  Vector2D              

>> v2 = Vector2D(-3, 2)
v2 = 
Two-dimensional Vectors: (-3.00, 2.00)

>> add(v1, v2)
ans = 
Two-dimensional Vectors: (0.00, 6.00)

>> getMagnitude(v1)
ans =
     5
```

### Overloading Functions and Operators

MATLAB allows the users to assigne new rules for the operators. For instance, `<` is for comparing numbers of types such as `double`, but we can actually define a new definition so that `<` can be used to compare something else. 

For example, we now define a new class for rectangles:
```MATLAB
classdef Rectangle
    
    properties
        len = 0;
        width = 0;
        % Default properties of rectangles
    end

    methods

        function obj = Rectangle(l, w)
            if nargin == 2  % Mistake-proofing
                obj.len = l;
                obj.width = w;
            end
        end
        
        % Area
        function outarg = rectarea(obj)
            outarg = obj.len * obj.width;
        end
        
        % rec1 < rec2 if the area of rec1 is less than that of rec2
        function out = lt(obja, objb)
            out = rectarea(obja) < rectarea(objb);
        end
    end
end
```
where we define that for rectangles `rec1` and `rec2`, `rec1 < rec2` if the area of `rec1` is less than the area of `rec2`:
```MATLAB
>> rec1 = Rectangle(3, 5)
rec1 = 
  Rectangle with properties:

      len: 3
    width: 5
>> rec2 = Rectangle(2, 6)
rec2 = 
  Rectangle with properties:

      len: 2
    width: 6
>> out(rec1, rec2)
>> lt(rec1, rec2)
ans =
  logical
   0
```

### Inheritance and the Handle Class

*Inheritance* is when one class is derived from another. The initial class is called the *superclass*, and the derived calss is called the *subclass*.  

A subclass is a new class that has the properties and methods of the superclass, plus it can have its own properties and methods. The methods in a subclass can override methods from the superclass if they have the same name.

Suppose we have a class `superlass`, and now we want to define a subclass for it. A subclass `subclass` is define by `<` operator: `classdef subclass < superclass`. The general structure of subclasses is:
```MATLAB
classdef Subclass < Superclass

    properties
        % properties
    end

    methods
        % constructor functions
    end

end
````
For example, let the previous example `Rectangle` be the superclass, and we define a subclass for cubes:
```MATLAB
classdef cuboid < Rectangle
    % Inheritage legnth, width and area from Rectangle

    properties
        height = 0
    end

    methods

        function obj = cuboid(l, w, h)
            
            if nargin < 3
                l = 0; w = 0; h = 0;
            end
            
            obj@Rectangle(l, w);
            obj.height = h;
            
        end

        function outarg = cubvol(obj)
            outarg = obj.len * obj.height * obj.widht
        end

    end

end
```
If we have a function that be named after with the same name of a certain function in the superclass, we call it override. In the above example, there have been a `obj` in `Rectangle`, and now we define a new `obj` in `cuboid`. To call the original function, we may use `func@Superclass(input)` where `func` is the function name, and `input` should be in form of that in the superclass. Using the subclass:
```MATLAB
>> cub1 = cuboid(3, 4, 5)
cub1 = 
  cuboid with properties:

    height: 5
       len: 3
     width: 4
>> cubvol(cub1)
outarg =
    60
ans =
    60
```

Note that the subclasses must be placed in the same folder of that of the superclass.