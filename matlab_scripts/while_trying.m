% A script for trying while loops

inp = input('Enter a positive number: ');

while inp > 0
    fprintf('The number entered is: %d\n', inp)
    inp = input('Enter a positive number: ');
end

fprintf('%d is not positive.\n', inp)