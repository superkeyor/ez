function skip(reason)
% skip(reason)  Leave a test that cannot run here
    error('ez:skip','%s',reason);
end
