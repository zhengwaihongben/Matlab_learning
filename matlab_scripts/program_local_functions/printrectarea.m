% An example of local functions in program

function printrectarea(len, wid)
    area = calcrectarea(len,wid); 
    fprintf('Length: %d, Width: %d, Area: %d\n', len, wid, area);
end

function area = calcrectarea(len, wid)
    area = len * wid;
end