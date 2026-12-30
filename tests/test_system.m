function tests = test_system()
% the system, other programs, and ez.m itself
    tests = {
        'run and getos', @run
        'help of every function', @helps
        'findjobj', @findjobj_
        'sedit', @sedit
        'no other files needed', @alone
        'updateself', @updateself
        };
end

function run()
    if ispc, os = 'windows'; elseif ismac, os = 'mac'; else os = 'linux'; end
    same(ez.getos(), os);
    [~,text] = ez.run('echo hello',false); same(strtrim(text), 'hello');
    same(ez.toolboxExists({'No Such Toolbox'}), false);
end

function helps()
    if exist('OCTAVE_VERSION','builtin'), skip('octave has no help for methods'); end
    for name = {'ls','export','csv2cell'}
        if isempty(strfind(help(['ez.' name{1}]),[name{1} '('])), error('no help for %s', name{1}); end
    end
end

function findjobj_()
    if exist('OCTAVE_VERSION','builtin'), skip('only for matlab'); end
    if ~verLessThan('matlab','25.1'), fails(@() ez.findjobj(), 'since R2025a'); return; end
    if ~usejava('swing'), skip('needs java windows'); end
    fig = figure; closing = onCleanup(@() close(fig));
    button = uicontrol(fig,'String','hello'); drawnow; pause(1);
    found = ez.findjobj(button);
    same(char(found(1).getText()), 'hello');
end

function sedit()
    if ~ismac, fails(@() ez.sedit(), 'macOS only'); return; end
    fails(@() ez.sedit('no_such_function'), 'There is no file');
end

function alone()
    text = fileread(fullfile(fileparts(fileparts(mfilename('fullpath'))),'ez.m'));
    for word = {'export_fig(','xlwrite(','uiinspect(','javaaddpath('}
        if ~isempty(strfind(text,word{1})), error('ez.m still uses %s', word{1}); end
    end
end

function updateself()
% a copy of ez.m, outside the repository, in a matlab of its own, because the ez in use here must stay
    if exist('OCTAVE_VERSION','builtin'), skip('only for matlab'); end
    try, webread('https://raw.githubusercontent.com/superkeyor/ez/master/README.md'); catch, skip('no internet, or no README.md on GitHub yet'); end
    source = fullfile(fileparts(fileparts(mfilename('fullpath'))),'ez.m');
    fid = fopen('ez.m','w'); fprintf(fid,'%s',[fileread(source) '% old']); fclose(fid);
    command = sprintf('"%s" -batch "cd(''%s''); ez.updateself()"', fullfile(matlabroot,'bin','matlab'), pwd);
    [status,text] = system(command);
    if status~=0, error('%s', text); end
    text = fileread('ez.m');
    same(strncmp(text,'classdef ez',11), true); same(isempty(strfind(text,'% old')), true);
end
