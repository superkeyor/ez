function tests = test_files()
% paths, files and folders
    tests = {
        'paths', @paths
        'current script', @script
        'text files', @textfiles
        'ls, fls and lsd', @listing
        'cp', @cp
        'mv and rn', @mv
        'rm and exists', @rm
        'mkdir', @mkdirs
        'lns', @lns
        'stepfolder', @steps
        };
end

function touch(varargin)
    for i = 1:nargin, fid = fopen(varargin{i},'w'); fprintf(fid,'%s',varargin{i}); fclose(fid); end
end

function paths()
    same(ez.joinpath('a','b'), ['a' filesep 'b']);
    same(ez.jp('a',{'b';'c'}), {['a' filesep 'b'];['a' filesep 'c']});
    [folder,name,ext] = ez.splitpath('/a/b/c.txt/');
    same({folder,name,ext}, {'/a/b','c','.txt'});
    [~,name] = ez.sp({'a/b';'a/c'});
    same(name, {'b';'c'});
    same(ez.trimdir(' a/b/ '), 'a/b');
    same(ez.fullpath('x/../y'), fullfile(pwd,'y'));
    same(ez.parentdir('x/y/'), fullfile(pwd,'x'));
    same(ez.pr('x'), pwd);
    same(ez.isdirlike('a/b'), true); same(ez.isfilelike('a/b.c'), true); same(ez.isfilelike('a'), false);
    same(ez.cwd(), pwd); same(ez.pwd(), pwd);
    same(ez.whichdir('run_tests'), fileparts(mfilename('fullpath')));
    same(ez.whichdir('no_such_function'), '');
end

function script()
    here = fileparts(mfilename('fullpath'));
    same(ez.csd(), here);
    same(ez.csf(), 'test_files');
    start = pwd;
    old = ez.cd();
    now_in = pwd;
    cd(start);
    same({old,now_in}, {start,here});
end

function textfiles()
    evalc('ez.writeline(''one  '',''t.txt''); ez.writeline('' two'',''t.txt'');');
    same(ez.readlines('t.txt'), {'one';' two'});
    fid = fopen('empty.txt','w'); fclose(fid);
    same(ez.readlines('empty.txt'), {});
    fails(@() ez.readlines('none.txt'), 'Cannot read');
end

function listing()
    mkdir('d'); mkdir('d/e'); touch('a.txt','b.csv','.hidden','d/c.txt','d/e/f.txt');
    same(ez.ls('full',false), {'a.txt';'b.csv'});
    same(ez.ls(), {fullfile(pwd,'a.txt');fullfile(pwd,'b.csv')});
    same(ez.ls('*.txt','full',false), {'a.txt'});
    same(ez.ls('*.txt','d','full',false), {'c.txt'});
    same(ez.ls('regex','^b','full',false), {'b.csv'});
    same(ez.fls('*.txt','full',false), {'a.txt';'c.txt';'f.txt'});
    same(ez.lsd(), {'d'});
    same(numel(ez.ls('hidden',true)), 3);
    same(ez.ls('none*'), cell(0,1));
    fails(@() ez.ls('folder','none'), 'there is no folder');
end

function cp()
    touch('a.txt','b.txt'); mkdir('d'); touch('d/x.txt');
    same(ez.cp('a.txt','c.txt'), true); same(fileread('c.txt'), 'a.txt');
    ez.cp('b.txt','c.txt'); same(fileread('c.txt'), 'b.txt');
    ez.cp({'a.txt';'b.txt'},'new'); same(ez.isfile('new/b.txt'), true);
    ez.cp('d','copy'); same(ez.isfile('copy/x.txt'), true);
    ez.cp('d','copy'); same(ez.isfile('copy/d/x.txt'), true);
    fails(@() ez.cp('none','x'), 'There is no file');
    fails(@() ez.cp('d','copy'), 'exists already');
end

function mv()
    touch('a.txt','b.txt'); mkdir('d');
    ez.mv('a.txt','d'); same([ez.exists('a.txt') ez.isfile('d/a.txt')], [false true]);
    touch('a.txt'); fails(@() ez.mv('a.txt','d'), 'exists already');
    ez.rn('b.txt','c.txt'); same([ez.exists('b.txt') ez.isfile('c.txt')], [false true]);
    ez.rn('d','e'); same(ez.isfile('e/a.txt'), true);
    fails(@() ez.rn('c.txt','c.txt'), 'same name');
end

function rm()
    touch('a.txt','b.txt','it''s [1].txt'); mkdir('d'); touch('d/x.txt');
    same(ez.exists('*.txt'), true);
    ez.rm('it''s [1].txt'); same(ez.exists('it''s [1].txt'), false);
    ez.rm('*.txt'); same(ez.exists('*.txt'), false);
    ez.rm('d'); same(ez.isdir('d'), false);
    ez.rm('none');
end

function mkdirs()
    evalc('path = ez.mkdir(''a/b/c'');'); same(ez.isdir('a/b/c'), true);
    ez.mkdir('a/b/c');
    touch('f'); fails(@() ez.mkdir('f'), 'A file has this name');
end

function lns()
    touch('a.txt');
    if ispc, fails(@() ez.lns('a.txt','l'), 'Windows'); return; end
    ez.lns('a.txt','l'); same(fileread('l'), 'a.txt');
    ez.rm('l'); same(ez.isfile('a.txt'), true);
end

function steps()
    mkdir('01First'); mkdir('02Second'); mkdir('03Third');
    fid = fopen('02Second/ez_step_script.m','w'); fprintf(fid,'function r = ez_step_script(varargin)\nr = ez.stepfolder(varargin{:});\nend\n'); fclose(fid);
    folder = fullfile(pwd,'02Second');
    addpath(folder); removing = onCleanup(@() rmpath(folder));
    [~,a] = fileparts(ez_step_script()); [~,b] = fileparts(ez_step_script(1)); [~,c] = fileparts(ez_step_script('03'));
    same({a,b,c}, {'01First','03Third','03Third'});
    fails(@() ez_step_script(5), 'There is no step');
end
