shapes = {'Round', 'Rectangle', 'Triangle'}
idx = listdlg('PromptString', 'Please choose a shape:', ...
    'SelectionMode', 'single', ...
    'ListString', shapes, ...
    'Name', 'Area Calculator');

switch idx
    case 1
        r = input('Enter the radius: ');
        area = pi * r^2;
    case 2 
        w = input('Enter the length: ');
        h = input('Enter the width: ');
        area = w * h;
    case 3 
        b = input('Enter the base: ');
        h = input('Enter the height: ');
        area = 0.5 * b * h;
end

fprintf('The area is %.2f\n', shpaes{idx}, area);