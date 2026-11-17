% A script for trying echo-printing of `for` loops

vec = [];

for k = 1:5
    inp = input("Enter a number: ");
    fprintf("The %d-th numebr is: %.2f\n", k, inp)
    vec(k) = inp;
end

disp(vec)