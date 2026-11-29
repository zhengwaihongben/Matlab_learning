% Recursion

function recusion(sent)
[word, rest] = strtok(sent); % 切成「第一個字」和「剩下的字」
if ~isempty(rest)
    recusion(rest); % 先把剩下的字丟進去遞迴（無情地切）
end
disp(word) % 🌟 等遞迴全部結束後，才印出這個字
end