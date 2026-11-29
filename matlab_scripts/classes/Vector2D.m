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
            fprintf('Two-dimensional Vectors: (%.2f, %.2f)\n', obj.x, obj.y);
        end
    end
end