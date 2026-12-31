function tests = test_system()
% the system, other programs, and ez.m itself
    tests = {
        'run and getos', @run
        'help of every function', @helps
        'findj', @findj
        'sedit', @sedit
        'shortcut', @shortcut
        'no other files needed', @alone
        'version', @version_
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

function findj()
    if exist('OCTAVE_VERSION','builtin'), skip('only for matlab'); end
    if ~verLessThan('matlab','25.1'), fails(@() ez.findj(), 'since R2025a'); return; end
    if ~usejava('swing'), skip('needs java windows'); end
    ownuserpath();
    fig = figure; closing = onCleanup(@() close(fig));
    button = uicontrol(fig,'String','hello'); drawnow; pause(1);
    found = ez.findj(button);
    same(char(found(1).getText()), 'hello');
    same(exist(fullfile(pwd,'findj.m'),'file'), 2);
end

function sedit()
    if ~ismac, fails(@() ez.sedit(), 'macOS only'); return; end
    fails(@() ez.sedit('no_such_function'), 'There is no file');
end

function ownuserpath()
% userpath is the folder of the test, so that no shortcut gets into the one of the user
    fid = fopen('userpath.m','w'); fprintf(fid,'function p = userpath()\np = fileparts(mfilename(''fullpath''));\nend\n'); fclose(fid);
    rehash;
    same(userpath, fileparts(which('userpath')));
end

function shortcut()
    if exist('OCTAVE_VERSION','builtin'), skip('only for matlab'); end
    ownuserpath();

    text = evalc('ez.shortcut(''typeof'')');
    same(isempty(strfind(text,'typeof.m')), false);
    same(typeof(1), 'double');
    typeof('a'); same(ans, 'char');
    evalc('ez.shortcut({''splitpath'',''writeline''})');
    [folder,name,ext] = splitpath('/a/b.c'); same({folder,name,ext}, {'/a','b','.c'});
    evalc('writeline(''hello'',''log.txt'')'); same(strtrim(fileread('log.txt')), 'hello');
    fails(@() ez.shortcut('typeof'), 'already');
    fails(@() ez.shortcut('ls'), 'already');
    fails(@() ez.shortcut('csd'), 'looks at the script');
    fails(@() ez.shortcut('nothing'), 'no function');

    fid = fopen('fls.m','w'); fprintf(fid,'%% my own'); fclose(fid);
    fails(@() ez.shortcutrm('fls'), 'no shortcut');
    fails(@() ez.shortcut('trimdir','none'), 'no folder');
    mkdir('other');
    evalc('ez.shortcut(''trimdir'',''other'')'); same(exist(fullfile(pwd,'other','trimdir.m'),'file'), 2);
    evalc('ez.shortcutrm(''trimdir'',''other'')'); same(exist(fullfile(pwd,'other','trimdir.m'),'file'), 0);
    evalc('ez.shortcutrm(''typeof'')'); same(exist(fullfile(pwd,'typeof.m'),'file'), 0);

    % without arguments: the list
    evalc('ez.shortcut()'); same(exist(fullfile(pwd,'sedit.m'),'file'), 2);
    same(exist(fullfile(pwd,'findj.m'),'file'), 2);
    same(evalc('ez.shortcut()'), '');
    evalc('ez.shortcutrm()');
    left = dir('*.m'); same(sort({left.name}), {'fls.m','userpath.m'});
end

function alone()
    text = fileread(fullfile(fileparts(fileparts(mfilename('fullpath'))),'ez.m'));
    for word = {'export_fig(','xlwrite(','uiinspect(','javaaddpath('}
        if ~isempty(strfind(text,word{1})), error('ez.m still uses %s', word{1}); end
    end
end

function version_()
    if isempty(regexp(ez.version(),'^\d{4}\.\d\d\.\d\d(\.\d+)?$','once')), error('not a version: %s', ez.version()); end
end

function updateself()
% a copy of ez.m under another name, because the ez in use here must stay
    if exist('OCTAVE_VERSION','builtin'), skip('only for matlab'); end
    try, webread('https://raw.githubusercontent.com/superkeyor/ez/master/README.md'); catch, skip('no internet'); end
    source = fileread(fullfile(fileparts(fileparts(mfilename('fullpath'))),'ez.m'));
    fid = fopen('ezcopy.m','w'); fprintf(fid,'%s',regexprep(source,'^classdef ez','classdef ezcopy')); fclose(fid);
    rehash;
    evalc('ezcopy.updateself()');
    same(strncmp(fileread('ezcopy.m'),['classdef ez' char(10)],12), true);
end
