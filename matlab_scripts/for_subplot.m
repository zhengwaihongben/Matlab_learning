% Trying subplot

for i = 1:4
    x = linspace(0, 2*pi, 8*i);
    y = sin(x);
    subplot(2, 2, i) % plot at the i-th subplot
    plot(x, y, 'Color', 'r', 'LineStyle','-')
end