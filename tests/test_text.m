function tests = test_text()
% values, text, arrays, structs
    tests = {
        'trim', @trim
        'join', @join
        'replace and remove', @replace_remove
        'values', @values
        'sets', @sets
        'compare', @compare
        'printstruct', @printstruct
        'setdefault', @defaults
        'matchn', @matchn
        'messages', @messages
        };
end

function trim()
    same(ez.trim('  Hi   buddy  '), 'Hi buddy');
    same(ez.trim('  a  b  ','left'), 'a  b  ');
    same(ez.trim('  a  b  ','right'), '  a  b');
    same(ez.trim('  a  b  ','both'), 'a  b');
    same(ez.trim('--a--','both','-'), 'a');
    fails(@() ez.trim('a',3), 'how must be');
end

function join()
    same(ez.join(',',{'this','is'}), 'this,is');
    same(ez.join('_',[1,2,2]), '1_2_2');
    same(ez.join('\t',{1,2.5,'x'}), sprintf('1\t2.5\tx'));
    same(ez.join('','a','b','c'), 'abc');
    same(ez.join('|',{'1';'2'},'x',{'3';'4'}), {'1|x|3';'2|x|4'});
    same(ez.join(',',{}), '');
    same(ez.join('%',{'a','b'}), 'a%b');
    same(ez.join(',',{'50%','\n'}), '50%,\n');
    fails(@() ez.join(',',{'a','b'},{'c','d'}), 'n*1');
end

function replace_remove()
    same(ez.replace({'c','a','cat'},'cat','tom'), {'c';'a';'tom'});
    same(ez.replace({0,-1,1},-1,0), {0;0;1});
    same(ez.replace({0,-1,1},@(x) x~=0,5), {0;5;5});
    same(ez.replace({'cat',3},3,'x'), {'cat';'x'});
    same(ez.remove({'c','a','cat'},'cat'), {'c';'a'});
    same(ez.remove({1,[],'!!!',2},2), {1;[];'!!!'});
    same(ez.remove([1 2 3],2), {1;3});
    same(numel(ez.remove({1,1},1)), 0);
end

function values()
    same(ez.ifelse(true,1,2), 1);
    same(ez.ifelse(false,1,2), 2);
    same(ez.typeof('a'), 'char'); same(ez.type(1), 'double');
    same(ez.str(1.5), '1.5'); same(ez.num('1 23'), [1 23]); same(ez.num(3), 3);
    fails(@() ez.num({}), 'Unsupported');
    same(ez.len([1 2 3]), 3); same(ez.len([]), 0);
    same(ez.makenames('1 a'), 'x1A');
    same(numel(ez.moment()), 23);
    same(ez.moment('yyyy'), datestr(now,'yyyy'));
end

function sets()
    same(ez.unique([3 1 1]), [1 3]);
    same(ez.union([1 2],[2 3]), [1 2 3]);
    same(ez.intersect([1 2],[2 3]), 2);
    same(ez.setdiff([1 2],[2 3]), 1);
    same(ez.setxor([1 2],[2 3]), [1 3]);
    same(ez.ismember([1 2],[2 3]), [false true]);
    [~,i] = ez.unique([5 5 6]);
    same(i, [2 3]);         % the last one, as before R2012b
end

function compare()
    a = struct('x',1,'y',struct('z',NaN,'w','t'));
    b = struct('y',struct('w','t','z',NaN),'x',1);
    [~,result] = evalc('ez.compare(a,b)');
    same(result, true);
    b.y.w = 's';
    [text,result] = evalc('ez.compare(a,b)');
    same(result, false);
    if isempty(strfind(text,'Diff')), error('no report'); end
end

function printstruct()
    text = ez.printstruct(struct('abc',5));
    if isempty(strfind([text{:}],'abc')), error('no field'); end
    evalc('two = ez.printstruct({struct(''abc'',5),struct(''def'',6)});');
    if isempty(strfind([two{:}],'abc')) || isempty(strfind([two{:}],'def')), error('one of the structs is missing'); end
end

function defaults()
    same(withdefaults(1), {1,'b'});
    same(withdefaults(), {3,'b'});
end

function result = withdefaults(x)
    ez.setdefault({'x',3,'y','b'});
    result = {x,y};
end

function matchn()
    same(ez.matchn([1 2 3 4 5 6 7 8],[1 4 2 3]), [1 4 2 3 5 8 6 7]);
end

function messages()
    same(evalc('ez.print(''a%d'',1)'), sprintf('a1\n'));
    same(evalc('ez.pprint(''hello %%'')'), sprintf('hello %%\n'));
    same(evalc('ez.pprint(''hello'',''red'')'), sprintf('hello\n'));
    fails(@() ez.error('stop %d',1), 'stop 1');
    ez.logon('log.txt'); disp('in the log'); ez.logoff();
    if isempty(strfind(fileread('log.txt'),'in the log')), error('nothing in the log'); end
end
