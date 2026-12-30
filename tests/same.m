function same(actual, expected)
% same(actual, expected)  Stop if two values are not equal
    if ~isequaln(actual, expected) || ~strcmp(class(actual),class(expected))
        error('ez:same','got %s, expected %s', show(actual), show(expected));
    end
end

function text = show(x)
    text = strtrim(regexprep(evalc('disp(x)'),'\s+',' '));
    sizes = sprintf('%dx',size(x));
    text = sprintf('[%s %s] %s', sizes(1:end-1), class(x), text(1:min(end,200)));
end
