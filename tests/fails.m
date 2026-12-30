function fails(fun, words)
% fails(fun, words)  Stop if fun does not end with an error that has these words
    try
        fun();
    catch problem
        if isempty(strfind(problem.message,words)), error('ez:fails','wrong error: %s', problem.message); end
        return;
    end
    error('ez:fails','no error, expected: %s', words);
end
