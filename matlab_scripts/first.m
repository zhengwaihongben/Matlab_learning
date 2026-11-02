% First

figure(1)

x = 0: pi/20 :2*pi ;

y1 = sin (x);

y2 = cos (x);

hold on

plot(x, y1, 'Color', 'r', 'Marker', 'none');

plot(x, y2, 'Color', 'b', 'Marker', 'none');

title('sine, cosin in $[0, 2\pi]$', 'Interpreter','latex');

legend('y = \sin x', 'y = \cos x', 'y = \tan x', 'Interpreter', 'latex');


figure(2)

hold on

x2 = 0:0.25:50 ;

y3 = log(x2) ;

y4 = exp(- (x2).^2 /(800)) ;

plot(x2, y3, 'Color', 'c', 'Marker', 'none');

plot(x2, y4, 'Color', 'g', 'Marker', 'none');

grid on
