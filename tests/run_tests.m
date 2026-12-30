function run_tests(varargin)
% run_tests([area, ...])  Test ez.m, in matlab and in octave
% area: text, files, tables, figures, system. Without one, all
% Each test has its own empty folder. It stops with an error if a test fails.
    here = fileparts(mfilename('fullpath'));
    addpath(here, fileparts(here));
    areas = varargin;
    if isempty(areas), areas = {'text','files','tables','figures','system'}; end
    failed = {}; passed = 0; skipped = 0;
    start = pwd;
    for a = 1:numel(areas)
        tests = feval(['test_' areas{a}]);
        for t = 1:size(tests,1)
            name = [areas{a} ': ' tests{t,1}];
            folder = tempname;
            mkdir(folder);
            cd(folder);
            try
                tests{t,2}();
                passed = passed+1;
                fprintf('ok    %s\n', name);
            catch problem
                if strcmp(problem.identifier,'ez:skip')
                    skipped = skipped+1;
                    fprintf('skip  %s (%s)\n', name, problem.message);
                else
                    failed{end+1} = name;
                    fprintf('FAIL  %s\n      %s\n', name, strrep(problem.message,char(10),' '));
                    for s = 1:min(3,numel(problem.stack)), fprintf('      %s:%d\n', problem.stack(s).name, problem.stack(s).line); end
                end
            end
            cd(start);
            rmdir_quietly(folder);
        end
    end
    fprintf('\n%d passed, %d skipped, %d failed, %s\n', passed, skipped, numel(failed), version);
    if ~isempty(failed), error('ez:tests','Failed: %s', strjoin(failed,'; ')); end
end

function rmdir_quietly(folder)
    if exist('OCTAVE_VERSION','builtin'), confirm_recursive_rmdir(false,'local'); end
    [~,~] = rmdir(folder,'s');
end
