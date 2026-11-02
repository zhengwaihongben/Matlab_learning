% Execution document of calculating volume of ellipsoidal shells

a1 = input('Enter the semi-axis a of the outer ellipse: ');
b1 = input('Enter the semi-axis b of the outer ellipse: ');
c1 = input('Enter the semi-axis c of the outer ellipse: ');

a2 = input('Enter the semi-axis a of the inner ellipse: ');
b2 = input('Enter the semi-axis b of the inner ellipse: ');
c2 = input('Enter the semi-axis c of the inner ellipse: ');

V = ellipsoidal_shell(a1, b1, c1, a2, b2, c2);

fprintf('The volume of the shell is %.2f\n', V)