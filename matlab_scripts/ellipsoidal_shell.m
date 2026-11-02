% This is a function to calculate the volume of ellipsoidal shells.
% Inputs: 
% a1, b1, c1 semi-axes of the outer ellipse
% a2, b2, c2 semi-axes of the inner ellipse.
% where a2 < a1, b2 < b1, c2 < c1.
% Output: V volume
% Formula of Volume of Ellipses: V = (4/3)*pi*a*b*c
% Main formula: V = (4/3)*pi*(a1*b1*c1 - a2*b2*c2)

function V = ellipsoidal_shell(a1, b1, c1, a2, b2, c2)
% Volumne equals to the difference of that of the outer and inner ellipse
% V = V1 - V2

V = V_ellipse(a1, b1, c1) - V_ellipse(a2, b2, c2);

end

function V_e = V_ellipse(a, b, c)
% Volume of ellipse

V_e = (4/3)*pi*a*b*c ; 

end