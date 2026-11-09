% This script calculates the area of a circle
% It error-checks the user's radius

radius = input('Please input the radius of the circle: ');

if radius <= 0
    error('Sorry; %.2f is not a valid radius\n', radius)
else
    area = pi * radius^2
    fprintf('The area of a circle of radius %.2f units is $.2f', radius, area)
end
disp('This is out of the statement')