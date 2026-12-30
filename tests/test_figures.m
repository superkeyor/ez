function tests = test_figures()
% figures
    tests = {
        'pdf, eps and images', @formats
        'size, magnify and nocrop', @sizes
        'transparent', @transparent
        'pages and bookmarks', @bookmarks
        'tif pages', @tif
        'wrong options', @wrong
        'the figure stays as it was', @unchanged
        'find and close', @find
        'wintop', @wintop
        'ps2pdf', @ps2pdf
        };
end

function fig = figure_()
    if exist('OCTAVE_VERSION','builtin'), skip('octave has no exportgraphics'); end
    fig = figure('Name','','Position',[100 100 400 300]);
    ax = axes('Parent',fig,'Position',[.3 .3 .4 .4]);
    plot(ax,1:3);
    title(ax,'the title');
end

function formats()
    fig = figure_(); closing = onCleanup(@() close(fig));
    uicontrol(fig,'String','button');
    for name = {'a.pdf','a.eps','a.jpg','a.png','a.tif','a.bmp'}
        ez.export(name{1});
        info = dir(name{1});
        if isempty(info) || info.bytes<500, error('%s is missing or empty', name{1}); end
    end
    ez.export('b'); same(ez.isfile('b.pdf'), true);
    ez.export(); same(numel(ez.ls('Fig_*.pdf')), 1);
    ez.export('q1.jpg','q10',fig); ez.export('q2.jpg','-q100');
    one = dir('q1.jpg'); two = dir('q2.jpg');
    same(one.bytes<two.bytes, true);
    % no warnings, eg, about the button
    same(evalc('ez.export(''a.pdf'')'), '');
    same(evalc('ez.export(''a.png'',''nocrop'')'), '');
end

function sizes()
    fig = figure_(); closing = onCleanup(@() close(fig));
    ez.export('a.png'); ez.export('b.png','m2'); ez.export('c.png','nocrop','m2');
    a = size(imread('a.png')); b = size(imread('b.png')); c = size(imread('c.png'));
    same(abs(b(2)/a(2)-2)<.1, true);
    same(abs(c(2)/c(1)-4/3)<.02, true); same(c(2)>b(2), true);
    for color = {fig.Color, [.2 .4 .8]}
        fig.Color = color{1}; ez.export('c.png','nocrop');
        c = imread('c.png'); same(all(abs(double(squeeze(c(1,1,:)))'/255-color{1})<.02), true);
    end
    ez.export('a.pdf'); ez.export('c.pdf','nocrop');
    a = box('a.pdf'); c = box('c.pdf');
    same(c(3)>a(3)*1.2, true); same(abs(c(3)/c(4)-4/3)<.03, true);
end

function result = box(path)
    found = regexp(fileread(path),'/MediaBox\s*\[([^\]]*)\]','tokens','once');
    result = str2num(found{1});
end

function transparent()
    fig = figure_(); closing = onCleanup(@() close(fig));
    fig.Color = [.5 .5 1];
    ez.export('a.png','transparent','nocrop');
    [~,~,alpha] = imread('a.png');
    same(alpha(3,3), uint8(0)); same(max(alpha(:)), uint8(255));
    ez.export('a.pdf','transparent'); same(ez.isfile('a.pdf'), true);
end

function bookmarks()
    fig = figure_(); closing = onCleanup(@() close(fig));
    fig.Name = ['B (p<.05) \ ' char([233 945])];
    ez.export('a.pdf','bookmark');
    fig.Name = '';
    ez.export('a.pdf','append');
    ez.export('a.pdf','append','nocrop','bookmark');
    ez.export('a.pdf','append');
    [titles,targets,pages] = outline('a.pdf');
    same(titles, {['B (p<.05) \ ' char([233 945])],'the title'});
    same(numel(pages), 4); same(targets, pages([1 3]));
    % a new file has no bookmarks of the old one
    ez.export('a.pdf');
    same(numel(outline('a.pdf')), 0);
    if ~ispc
        [status,~] = system('command -v gs');
        if status==0
            ez.export('b.pdf','bookmark'); ez.export('b.pdf','append','bookmark');
            [status,text] = system('LD_LIBRARY_PATH= DYLD_LIBRARY_PATH= gs -dBATCH -dNOPAUSE -sDEVICE=nullpage b.pdf 2>&1');
            same(status, 0);
            if isempty(strfind(text,'Page 2')) || ~isempty(regexpi(text,'error|repair|warning')), error('ghostscript: %s', text); end
        end
    end
end

function [titles,targets,pages] = outline(path)
% read the file on its own, not with the functions in ez.m
    text = fileread(path,'Encoding','ISO-8859-1');
    text = text(1:end);
    titles = {}; targets = []; pages = [];
    index = regexp(text,'startxref\s+(\d+)\s+%%EOF\s*$','tokens','once');
    if isempty(index), error('no index'); end
    if ~strcmp(text(str2double(index{1})+(1:4)),'xref'), error('the index is not where the file says'); end
    root = regexp(text,'/Root (\d+) 0 R','tokens'); root = lastobject(text,root{end}{1});
    group = regexp(root,'/Pages\s*(\d+) 0 R','tokens','once'); group = lastobject(text,group{1});
    kids = regexp(group,'/Kids\s*\[(.*?)\]','tokens','once'); kids = regexp(kids{1},'(\d+) 0 R','tokens');
    pages = cellfun(@(k) str2double(k{1}), kids);
    id = regexp(root,'/Outlines\s*(\d+) 0 R','tokens','once');
    if isempty(id), return; end
    id = regexp(lastobject(text,id{1}),'/First (\d+) 0 R','tokens','once');
    while ~isempty(id)
        item = lastobject(text,id{1});
        code = regexp(item,'/Title<FEFF([0-9A-F]*)>','tokens','once');
        target = regexp(item,'/Dest\[(\d+)','tokens','once');
        titles{end+1} = char(hex2dec(reshape(code{1},4,[])')');
        targets(end+1) = str2double(target{1});
        id = regexp(item,'/Next (\d+) 0 R','tokens','once');
    end
end

function body = lastobject(text, id)
    body = regexp(text,['[\r\n]' id ' 0 obj(.*?)endobj'],'tokens');
    body = body{end}{1};
end

function tif()
    fig = figure_(); closing = onCleanup(@() close(fig));
    ez.export('a.tif'); ez.export('a.tif','append');
    same(numel(imfinfo('a.tif')), 2);
end

function wrong()
    fig = figure_(); closing = onCleanup(@() close(fig));
    fails(@() ez.export('a.pdf','apend'), 'There is no option apend');
    fails(@() ez.export('a.jpg','bookmark'), 'only for pdf');
    fails(@() ez.export('none/a.pdf'), 'There is no folder');
end

function unchanged()
    fig = figure_(); closing = onCleanup(@() close(fig));
    set(fig,'Color',[.2 .4 .6],'PaperPositionMode','manual');
    before = numel(findall(fig));
    ez.export('a.pdf','nocrop'); ez.export('a.png','nocrop','transparent');
    same(get(fig,'Color'), [.2 .4 .6]); same(char(get(fig,'PaperPositionMode')), 'manual');
    same(numel(findall(fig,'Type','rectangleshape')), 0);
    same(numel(findall(fig))-before<=1, true);     % matlab may keep the empty layer of annotations
end

function find()
    if exist('OCTAVE_VERSION','builtin'), skip('needs a display'); end
    fig = figure('Name','ez one'); other = figure('Name','ez two');
    same(ez.winfind('^ez one$')==fig, true);
    ez.winclose('^ez '); same([ishghandle(fig) ishghandle(other)], [false false]);
end

function wintop()
    fig = figure_(); closing = onCleanup(@() close(fig));
    if verLessThan('matlab','25.1')
        if ~usejava('swing') || batchStartupOptionUsed, skip('needs windows'); end
        ez.wintop(fig); ez.wintop(fig);
    else
        ez.wintop(fig); same(char(get(fig,'WindowStyle')), 'alwaysontop');
        ez.wintop(fig); same(char(get(fig,'WindowStyle')), 'normal');
    end
end

function ps2pdf()
    fid = fopen('a b.ps','w'); fprintf(fid,'%%!PS\nnewpath 100 100 moveto 200 200 lineto stroke showpage\n'); fclose(fid);
    try
        ez.ps2pdf('a b.ps','c d.pdf');
    catch problem
        if strcmp(problem.identifier,'ez:ps2pdf:noGhostscript'), skip('no ghostscript'); end
        rethrow(problem);
    end
    one = dir('c d.pdf');
    ez.ps2pdf('a b.ps','c d.pdf',true,true,true,80);
    two = dir('c d.pdf');
    same(two.bytes>one.bytes, true);
    ez.ps2pdf('a b.ps','c d.pdf',true,false,false,101);
    fails(@() ez.ps2pdf('none.ps','x.pdf'), 'There is no file');
end
