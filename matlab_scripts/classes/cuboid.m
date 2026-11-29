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
            outarg = obj.len * obj.height * obj.width
        end

    end

end