function tests = test_tables()
% tables, Excel and csv
    tests = {
        'csv', @csv
        'csv of other programs', @csvother
        'cells and tables', @cells
        'savex and readx', @excel
        'savex of a cell', @excelcell
        'savex replaces the file', @replaces
        'xls2cell', @xls2cell
        };
end

function needstables()
    if exist('OCTAVE_VERSION','builtin'), skip('octave has no tables'); end
end

function csv()
    C = {'n','s','v';1,'a,1',[1 2 3];1.123456789,'say "hi"',[];true,sprintf('two\nlines'),{1}};
    ez.cell2csv('a.csv',C);
    same(ez.csv2cell('a.csv'), {'n','s','v';1,'a,1',[1 2 3];1.123456789,'say "hi"',[];'TRUE',sprintf('two\nlines'),'NA'});
    ez.cell2csv('b.csv',{}); same(ez.csv2cell('b.csv'), {});
end

function csvother()
    fid = fopen('a.csv','w'); fprintf(fid,'id,when,what\r\n007,2020-01-02,sum\r\n,-1.5e3,\r\nlast'); fclose(fid);
    same(ez.csv2cell('a.csv'), {'id','when','what';7,'2020-01-02','sum';[],-1500,[];'last',[],[]});
    fails(@() ez.csv2cell('none.csv'), 'Cannot read');
end

function cells()
    needstables();
    T = ez.append(ez.header({'name','n'}),{'a',2});
    T = ez.append(T,{'b',3});
    same(ez.t2c(T), {'name','n';'a',2;'b',3});
    T = ez.c2t({'my name','n';'a',2;'b',3});
    same(T.Properties.VariableNames, {'myName','n'}); same(T.n, [2;3]);
end

function excel()
    needstables();
    T = table([1;2.5],{'a';'b & <c>'},'VariableNames',{'n','s'});
    ez.savex(T,'t.xlsx'); same(ez.readx('t.xlsx'), T);
    ez.writex(T,'t.csv'); same(ez.readx('t.csv'), T);
    fails(@() ez.savex(T,'t'), 'extension');
end

function excelcell()
    needstables();
    ez.savex(ez.c2t({'a','b';1,'x';'y',[]}),'t.xlsx');
    ez.savex({'a','b';1,'x';2,'y'},'c.xlsx');
    T = ez.readx('c.xlsx'); same(T.b, {'x';'y'});
end

function replaces()
    needstables();
    ez.savex(table((1:9)'),'t.xlsx'); ez.savex(table((1:2)'),'t.xlsx');
    same(height(ez.readx('t.xlsx')), 2);
end

function xls2cell()
    needstables();
    ez.savex({'a','b';1,'x'},'c.xlsx');
    [raw,num] = ez.xls2cell_windows_w_excel('c.xlsx');
    same(raw, {'a','b';1,'x'}); same(num, 1);
end
