% Trying function functions

function function_functions(funh)
    x = -6:1:6;
    y = funh(x);
    plot(x, y, "LineStyle", "-")
    xlabel('x')
    ylabel('fn(x)')
end