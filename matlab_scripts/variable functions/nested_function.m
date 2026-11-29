% Trying Nested Functions
function volume = nested_function(height, radius)
    % Calculating the volume of a cylinder of a specific height and radius
    volume = base * height;
    function basearea = base
        basearea = pi * radius^2;
    end
end
