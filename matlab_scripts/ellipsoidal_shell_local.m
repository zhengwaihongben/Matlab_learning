% This is a function to calculate the volume of ellipsoidal shells with local function.
% Inputs: 
% a1, b1, c1 semi-axes of the outer ellipse
% a2, b2, c2 semi-axes of the inner ellipse.
% where a2 < a1, b2 < b1, c2 < c1.
% Output: V volume
% Formula of Volume of Ellipses: V = (4/3)*pi*a*b*c
% Main formula: V = (4/3)*pi*(a1*b1*c1 - a2*b2*c2)

a1 = input('Enter the semi-axis a of the outer ellipse: ');
b1 = input('Enter the semi-axis b of the outer ellipse: ');
c1 = input('Enter the semi-axis c of the outer ellipse: ');

a2 = input('Enter the semi-axis a of the inner ellipse: ');
b2 = input('Enter the semi-axis b of the inner ellipse: ');
c2 = input('Enter the semi-axis c of the inner ellipse: ');

V = ellipsoidal_shell(a1, b1, c1, a2, b2, c2);

fprintf('The volume of the shell is %.2f\n', V)

function V = ellipsoidal_shell(a1, b1, c1, a2, b2, c2)
% Volumne equals to the difference of that of the outer and inner ellipse
% V = V1 - V2

V = (4/3)*pi*(a1*b1*c1 - a2*b2*c2);

end