% Trying nested loops
c = input('Enter the number of columns:');
r = input('Enter the number of rows:');
mat = randi([-10, 10], c, r)
sum = 0;
for m = 1:c
    for n = 1:r
        if mat(m, n) > 0 
            sum = sum + mat(m ,n);
        end
    end
end
fprintf('The sum is: %d\n', sum)