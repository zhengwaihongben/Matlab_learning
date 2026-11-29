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