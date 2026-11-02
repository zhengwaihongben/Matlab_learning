% plot function trying

x = 0:pi/6:pi;
y = sin(x);
plot(x, y, 'Marker', '.', 'MarkerSize', 15);
title('$y = \sin x$ for $x \in [0, \pi]$', 'Interpreter', 'latex', 'FontSize', 16);
xlabel('$t$ time in second', 'Interpreter', 'latex');
ylabel('$d$ distance in metre', 'Interpreter', 'latex');
axis([-1 4 -2 2]);

figure(2);
x2 = 0:0.5:3;
y2 = exp(x2);
y3 = log(x2)
hold on
plot(x2, y2, 'Marker','*', 'Color', 'c', 'MarkerEdgeColor', 'b');
plot(x2, y3, 'Marker','*', 'Color', 'r', 'MarkerEdgeColor', 'b')
title('Values of $e^x$ and $log(x)$ for $x \in [0, 3]$', 'Interpreter', 'latex', 'FontSize', 16);

legend('y = e^x', 'y = log(x)')