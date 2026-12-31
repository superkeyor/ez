classdef ez
    % ez  Easy commands for files, text, tables, figures and dialogs, in one file
    % author=jerryzhujian9@gmail.com, June 15 2014, 07:59:26 PM CDT
    %
    % Copy this file to a folder in the search path of matlab (e.g. put in userpath), nothing else is needed.
    % For R2022a and newer.
    %
    % usage: ez.method(), eg, ez.GetDir()
    % or import one: import ez.GetDir, then GetDir(). import ez.* would also replace ls, cd, print etc. of matlab. ez.shortcut makes one permanent
    % help ez.method shows more about one of them
    %
    % <functions: written by scripts/help.py>
    % Settings
    %
    % Help and workspace
    %     showhelp()  Show the help of the function that calls it
    %     setdefault({'name',value, ...})  Set default values of arguments that were not given
    %     clear()  Clear the command window and all variables, close all figures
    %     clean()  The same as ez.clear
    %     view(name)  Open a variable in the Variables editor
    %     version()  The version of this ez.m, the date when it was published
    %     updateself([force])  Update ez.m from GitHub, or publish it from the computer of the developer
    %     shortcut([name, folder])  Let functions of ez also work without ez., eg, sedit for ez.sedit
    %     shortcutrm([name, folder])  Remove shortcuts of ez.shortcut
    %     GetVal(name)  The value of a variable in the base workspace, '' if there is none
    %     toolboxExists({'name', ...})  Whether toolboxes are installed
    %     v2m([name])  Save a variable as a script that makes it again, default 'matlabbatch'
    %
    % Messages, logs and time
    %     print(format, ...)  Print a message and a new line, as fprintf
    %     pprint(text[, color])  Display a colored message and a new line
    %     error(msg, ...)  Stop with an error message
    %     writeline(line[, path])  Append a line to a file, and show it
    %     logon([path])  Also write everything that is displayed to a file, default 'diary.log'
    %     logoff()  Stop the log of ez.logon
    %     sleep([seconds])  Wait. Without seconds, until a key is pressed
    %     moment([format])  The current time as text
    %
    % Values and text
    %     ifelse(test, s1, s2)  s1 if the test is true, else s2
    %     typeof(x)  The type of a value, as class()
    %     type(x)  The same as ez.typeof
    %     str(x[, format])  A number as text
    %     num(x)  Text as a number
    %     len(x)  The length of an array
    %     trim(s[, how, chars])  Remove extra spaces, or other characters
    %     join(sep, string1, string2, ...), join(sep, array)  Glue strings or an array together
    %     makenames(names)  Turn text into valid names of variables
    %
    % Arrays, cells and structs
    %     replace(cellArray, item, replacement)  Replace all occurrences of an item in a cell array
    %     remove(cellArray, item)  Remove all occurrences of an item from a cell array
    %     matchn(x, order)  Reorder each group of n elements
    %     unique(x)  The different values, sorted
    %     union(a, b)  Values in a or b
    %     intersect(a, b)  Values in both
    %     setdiff(a, b)  Values in a but not in b
    %     setxor(a, b)  Values in only one of them
    %     ismember(a, b)  Whether each value of a is in b
    %     compare(S1, S2)  Whether two structs are equal, with a report
    %     printstruct(S[, option, value, ...])  Print what is in a struct
    %
    % Paths
    %     cwd()  The current folder
    %     pwd()  The same as ez.cwd
    %     csd()  The folder of the script that calls it (current script dir)
    %     csf()  The name of the script that calls it, without folder and extension
    %     cd([path])  Change folder. Without a path, to the folder of the script that calls it
    %     cf()  Change to the folder in the front window of Finder, or of xplorer2 on Windows
    %     [folder, projFolder] = stepfolder(step)  The folder of another step of a project, eg, 02Slicing
    %     whichdir(name)  The folder of a file in the search path, '' if there is none
    %     addpath(path, ...)  Add folders to the search path
    %     fullpath(path)  The full path
    %     parentdir(path)  The folder that contains a file or folder
    %     pr(path)  The same as ez.parentdir
    %     [folder, name, ext] = splitpath(path)  Split a path
    %     sp(path)  The same as ez.splitpath
    %     joinpath(part1, part2, ...)  Join the parts of a path
    %     jp(part1, part2, ...)  The same as ez.joinpath
    %     trimdir(path)  Remove spaces around a path, and / or \ at its end
    %     isdirlike(path)  Whether a path looks like a folder: it has no extension
    %     isfilelike(path)  Whether a path looks like a file: it has an extension
    %     isfile(path)  Whether a file exists
    %     isdir(path)  Whether a folder exists
    %     exists(path)  Whether a file or folder exists
    %
    % Files and folders
    %     ls([pattern, folder, option, value, ...])  List the files in a folder
    %     fls([pattern, folder, option, value, ...])  List the files in a folder and all its subfolders
    %     lsd([pattern, folder, option, value, ...])  List the folders in a folder
    %     [path, status] = mkdir(path[, print2scr])  Make a folder
    %     rm(path)  Remove files and folders for good
    %     cp(src, dest)  Copy files and folders
    %     mv(src, dest)  Move files and folders
    %     rn(src, dest)  Rename a file or folder
    %     [status, result] = lns(src, dest)  Make a soft link, not on Windows
    %     readlines(path)  Read a text file into a nx1 cell, one line each
    %
    % System
    %     getos()  'mac', 'linux' or 'windows'
    %     [status, result] = run(cmd[, print2scr])  Run a command of the operating system
    %     open(path)  Open a file or folder with its default program, outside matlab
    %     sedit([path])  Open Sublime Text, macOS only
    %     gmail(to, subject, body, sender, email, password)  Send an email with Gmail
    %
    % Dialogs
    %     Alert(msg)  Show a message and wait
    %     Confirm(msg)  Ask Yes or No
    %     Inputs(values[, defaults, title])  Ask for one or more values
    %     GetDir([title, path])  Ask for a folder
    %     [files, folder] = GetFile([pattern, title, multiple])  Ask for one or more files
    %     [file, folder] = SetFile([defaultFileName, title])  Ask where to save a file
    %
    % Tables, Excel and csv
    %     readx(path[, option, value, ...])  Read an Excel or csv file into a table, as readtable
    %     savex(data, path)  Save a table or a cell array as an Excel or csv file
    %     writex(data, path)  The same as ez.savex
    %     header({'name', ...})  An empty table with these columns
    %     append(T, {value, ...})  Add a row to a table
    %     c2t(C)  A cell array with a header row as a table
    %     t2c(T)  A table as a cell array with a header row
    %     cell2csv(csvFile, cellArray)  Write a cell array to a csv file
    %     csv2cell(csvFile)  Read a csv file into a cell array
    %     [raw, num, txt] = xls2cell_windows_w_excel(path[, sheet, range])  Read a sheet of an Excel file, obsolete: use ez.readx
    %
    % Figures
    %     export([path, option, ..., fig])  Save a figure as pdf, eps, jpg, png, tif or bmp
    %     ps2pdf(src, dest[, crop, append, gray, quality])  Convert a ps or eps file to pdf
    %     wintop([fig])  Keep a figure on top of the other windows, or stop doing so
    %     winfind(regexname)  The figures with this name
    %     winclose([regexname])  Close the figures with this name, or all
    %     winmove([fig, ]position)  Move a figure on the screen
    %     findj([control, option, ...])  Find the Java object behind a control, until R2024b
    %
    % </functions>
    %
    % # ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
    % # file save routine
    % # ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
    %
    % create a matrix y, with two rows
    % x = 0:0.1:1;
    % y = [x; exp(x)];
    %
    % % open a file for writing
    % % r: Open file for reading. 
    % % w: Open or create new file for writing. Discard existing contents, if any
    % % a: Open or create new file for writing. Append data to the end of the file.
    % % http://www.mathworks.com/help/matlab/ref/fopen.html
    % fid = fopen('exptable.txt', 'w');
    %
    % % print a title, followed by a blank line
    % % \t tab, %d, '%6.4f' prints pi as '3.1416' %s
    % % http://www.mathworks.com/help/matlab/ref/fprintf.html
    % fprintf(fid, 'Exponential Function\n\n');
    %
    % % print values in column order
    % % two values appear on each row of the file
    % fprintf(fid, '%f  %f\n', y);
    % fclose(fid);

    %% Settings
    properties(Constant)
        % functions that also work without ez. after the first ez.sedit, ez.findj or ez.shortcut()
        SHORTCUTS = {'sedit','findj'};
    end

    %% Help and workspace
    methods(Static)
        function showhelp()
            % showhelp()  Show the help of the function that calls it
            %
            % Write it in a function of your own, eg, for when it is called without arguments.
            %
            % Example:
            %     function result = myfunction(x)
            %     % myfunction(x)  What it does
            %         if nargin<1, ez.showhelp(); return; end
            %     end
            %
            % See also ez.setdefault

            ST = dbstack('-completenames');
            if isempty(ST), fprintf('\nYou must call this within a function\n\n'); return; end
            eval(sprintf('help %s', ST(2).name));
        end

        function setdefault(paircell)
            % setdefault({'name',value, ...})  Set default values of arguments that were not given
            %
            % name: an argument of the function that calls it
            % value: could be number, character, or even the result of a function, eg, ez.ls('path/to/sth')
            %
            % Notes:
            %     1. If an arg is passed a value, the default value is ignored.
            %     2. You do not have to list all args; not applicable to varargin.
            %     3. The pairs can be in one row, or one pair in each row.
            %
            % Example:
            %     function result = funcname(para1,para2,para3,varargin)
            %         ez.setdefault({'para1',3,'para2','abc'});
            %         % or
            %         ez.setdefault({'para1',3;
            %                        'para2','abc'});
            %     end
            %
            % See also ez.showhelp

            if (size(paircell,1)==1), paircell = reshape(paircell, 2, length(paircell)/2)'; end

            for i = 1:size(paircell,1)
                variable = paircell{i,1}; defaultValue = paircell{i,2};
                varExist = evalin('caller',sprintf('exist(''%s'',''var'')',variable));  % '' to escape
                if ~varExist
                    assignin('caller',variable,defaultValue);
                end
            end
        end

        function clear()
            % clear()  Clear the command window and all variables, close all figures
            %
            % It clears the variables of the base workspace, not those of the function that calls it.
            %
            % Example:
            %     ez.clear()
            %
            % See also ez.clean, ez.winclose

            % new version of matlab issues warning
            % ez.m could not be cleared because it contains MATLAB code that is currently executing
            S = warning('off','MATLAB:lang:cannotClearExecutingFunction');

            % clear command window, all variables. close all figures. show workspace/variables window
            clc;         % clear command window
            evalin('base','clear all');  % clear base workspace as well
            close all;   % close all figures
            % workspace;   % show/activate workspace/variables window
            commandwindow; % refocus to command window

            warning(S.state,'MATLAB:lang:cannotClearExecutingFunction');
        end

        function clean()
            % clean()  The same as ez.clear
            %
            % Example:
            %     ez.clean()
            %
            % See also ez.clear

            ez.clear();
        end

        function varargout = view(varargin)
            % view(name)  Open a variable in the Variables editor
            %
            % name: the name of the variable as text. A wrapper of openvar()
            %
            % Example:
            %     x = magic(4);
            %     ez.view('x')
            %
            % See also ez.GetVal

            [varargout{1:nargout}] = openvar(varargin{:});
        end

        function result = version()
            % version()  The version of this ez.m, the date when it was published
            %
            % result: eg, '2026.12.30'. It is the same for all that is published on one day
            %
            % Example:
            %     ez.version()
            %
            % See also ez.updateself

            result = '2026.12.30';  % written by publish.sh
        end

        function updateself(force)
            % updateself([force])  Update ez.m from GitHub, or publish it from the computer of the developer
            %
            % force: true to download also on the computer of the developer. Default false
            %
            % What it does depends on where this ez.m is, which it finds out itself:
            %     macOS, with publish.sh beside ez.m    runs publish.sh: it runs all tests, commits everything and pushes it.
            %                                           If a test fails, nothing is published
            %     otherwise, or with force              downloads the newest ez.m and overwrites this one.
            %                                           Changes of your own in it are lost
            %
            % Example:
            %     ez.updateself()
            %
            % See also ez.version

            if nargin<1, force = false; end
            file = [mfilename('fullpath') '.m'];
            folder = fileparts(file);
            script = fullfile(folder,'publish.sh');
            if ismac && isthere(script) && ~force
                status = system(['bash ' shellquote(script)],'-echo');
                if status~=0, error('ez was not published, see above'); end
                rehash;
                return;
            end

            temp = [tempname '.m'];
            removing = onCleanup(@() ez.rm(temp));
            websave(temp,'https://raw.githubusercontent.com/superkeyor/ez/master/ez.m');
            % eg, a page to sign in to the network is not ez.m
            if isempty(regexp(fileread(temp),'^classdef ez\s','once')), error('The download is not ez.m, so nothing is changed'); end
            transfer(@copyfile, temp, file);
            rehash;
            fprintf('%s is updated\n', file);
        end

        function shortcut(name, folder)
            % shortcut([name, folder])  Let functions of ez also work without ez., eg, sedit for ez.sedit
            %
            % name: the name of a function, without ez., or a cell array of names. Without it, those of
            %     SHORTCUTS, a list at the top of ez.m, that do not have one yet
            % folder: where to save the shortcuts. It must be in the search path of matlab. Default userpath
            %
            % Notes:
            %     1. Each shortcut is a small file name.m in the folder, so it works in every session.
            %     2. It never replaces anything: if matlab has the name already, eg, ls, it stops with an error.
            %     3. Functions that look at the script that calls them, eg, ez.csd, cannot have a shortcut.
            %     4. ez.sedit and ez.findj also make those of the list.
            %
            % Example:
            %     ez.shortcut('savex')
            %     savex({1,2}, 'results.xlsx')    % the same as ez.savex
            %     ez.shortcut()                   % those of the list
            %
            % See also ez.shortcutrm, ez.sedit

            % matlab finds a function by the name of its file, so one file cannot hold several shortcuts
            if nargin<2, folder = userpath; end
            folder = shortcutfolder(folder);
            if nargin<1, name = ez.SHORTCUTS(cellfun(@(e) exist(e)==0, ez.SHORTCUTS)); end
            for each = cellstr(name)
                name = each{1};
                if ~any(strcmp(name,setdiff(methods('ez'),{'ez'}))), error('There is no function ez.%s', name); end
                if any(strcmp(name,{'showhelp','setdefault','v2m','csd','csf','cd','stepfolder','GetDir','SetFile'})), error('ez.%s looks at the script that calls it, so it cannot have a shortcut', name); end
                if exist(name), error('There is already another %s: %s', name, which(name)); end

                path = fullfile(folder,[name '.m']);
                if isthere(path), error('There is already a file %s', path); end
                fid = fopen(path,'w');
                if fid<0, error('Cannot write %s', path); end
                fprintf(fid,['function varargout = %1$s(varargin)\n' ...
                             '%% %1$s  The same as ez.%1$s. Made by ez.shortcut\n' ...
                             '%%\n' ...
                             '%% See also ez.%1$s\n\n' ...
                             '    [varargout{1:nargout}] = ez.%1$s(varargin{:});\n' ...
                             'end\n'], name);
                fclose(fid);
                rehash;
                fprintf('%s now also works without ez.: %s\n', name, path);
            end
        end

        function shortcutrm(name, folder)
            % shortcutrm([name, folder])  Remove shortcuts of ez.shortcut
            %
            % name: the name of a function, without ez., or a cell array of names. Without it, all shortcuts in the folder
            % folder: where the shortcuts are. Default userpath
            %
            % Notes:
            %     1. It only removes files that ez.shortcut made. The function of ez itself stays.
            %     2. ez.sedit and ez.findj make those of SHORTCUTS again, a list at the top of ez.m.
            %
            % Example:
            %     ez.shortcutrm('savex')
            %     ez.shortcutrm()                 % all
            %
            % See also ez.shortcut

            if nargin<2, folder = userpath; end
            folder = shortcutfolder(folder);
            made = @(name) isthere(fullfile(folder,[name '.m'])) && ...
                ~isempty(strfind(fileread(fullfile(folder,[name '.m'])), sprintf('The same as ez.%s. Made by ez.shortcut',name)));
            if nargin<1
                name = methods('ez')';
                name = name(cellfun(made,name));
                if isempty(name), fprintf('There are no shortcuts in %s\n', folder); end
            end
            for each = cellstr(name)
                path = fullfile(folder,[each{1} '.m']);
                if ~made(each{1}), error('There is no shortcut %s', path); end
                delete(path);
                rehash;
                fprintf('%s is removed\n', path);
            end
        end

        function result = GetVal(baseVarName)
            % GetVal(name)  The value of a variable in the base workspace, '' if there is none
            %
            % For use in a function: the base workspace has the variables of the command window.
            % name: the name of the variable as text
            %
            % Example:
            %     x = 3;
            %     ez.GetVal('x')          % 3
            %     ez.GetVal('nothing')    % ''
            %
            % See also ez.view

            try
                result = evalin('base', baseVarName);
            catch
                result = '';
            end
        end

        function tf = toolboxExists(requiredToolboxes)
            % toolboxExists({'name', ...})  Whether toolboxes are installed
            %
            % name: as ver shows it
            % Returns true if all of them are installed, else false. It also displays the answer.
            %
            % Example:
            %     ez.toolboxExists({'MATLAB','Image Processing Toolbox'})

            % get all installed toolbox names
            v = ver;
            % collect the names in a cell array
            [installedToolboxes{1:length(v)}] = deal(v.Name);

            % check
            tf = all(ismember(requiredToolboxes,installedToolboxes));

            % print out
            if tf
                disp('Congratulations, all required Matlab toolbox(es) installed!');
            else
                ez.pprint('Oops, at least one of the following required Matlab toolboxes is not installed:', 'red');
                fprintf('-----------------------------------------\n');
                fprintf('%s\n', requiredToolboxes{:});
                fprintf('-----------------------------------------\n');
                disp('You can type ''ver'' to see what you have installed.');
            end
        end

        function varargout = v2m(varNameString)
            % v2m([name])  Save a variable as a script that makes it again, default 'matlabbatch'
            %
            % name: the name of the variable as text
            % The script is a new temporary file, and opens in the editor: save it somewhere else to keep it.
            %
            % Example:
            %     S.name = 'a'; S.value = 1:3;
            %     ez.v2m('S')
            %
            % See also ez.printstruct

            ez.setdefault({'varNameString','matlabbatch'});
            fileName = [tempname,'.m'];
            [varargout{1:nargout}] = evalin('caller', sprintf('matlab.io.saveVariablesToScript(''%s'',''%s'')',fileName,varNameString));
            edit(fileName);
        end
    end

    %% Messages, logs and time
    methods(Static)
        function varargout = print(varargin)
            % print(format, ...)  Print a message and a new line, as fprintf
            %
            % Example:
            %     ez.print('%d files in %s', 3, 'data')    % 3 files in data
            %
            % See also ez.pprint, ez.writeline

            [varargout{1:nargout}] = fprintf(varargin{:});
            fprintf('\n');
        end

        function pprint(text, color)
            % pprint(text[, color])  Display a colored message and a new line
            %
            % color: 'Black','Cyan','Magenta','Blue','Green','Red','Yellow','White' or 'Purple' (default). Case-insensitive
            %
            % Notes:
            %     1. Text is a format as in fprintf: \n is a new line, and %% is a percent sign.
            %     2. Without color where matlab has none to offer: R2025a and newer, and without desktop.
            %
            % Example:
            %     ez.pprint('All done')
            %     ez.pprint(sprintf('%d errors', 3), 'red')
            %
            % See also ez.print

            % Strings are in Purple
            if nargin<2 || strcmpi(color,'purple'), color = 'Strings'; end
            % cprintf by default does not start a new line
            text = [text '\n'];
            if hasjavadesktop() && usejava('desktop'), cprintf(color,text); else fprintf(text); end
        end

        function varargout = error(varargin)
            % error(msg, ...)  Stop with an error message
            %
            % A wrapper of error(): msg can be a format as in fprintf, followed by its values.
            %
            % Example:
            %     ez.error('There is no subject %d', 3)
            %
            % See also ez.Alert

            [varargout{1:nargout}] = error(varargin{:});
        end

        function writeline(line,path)
            % writeline(line[, path])  Append a line to a file, and show it
            %
            % line: a string. For numbers use num2str or mat2str
            % path: a string, default 'output.txt' in the current folder. It is made if it does not exist
            %
            % Example:
            %     ez.writeline('subject 1 done', 'log.txt')
            %
            % See also ez.readlines, ez.logon

            if nargin<2, path = 'output.txt'; end

            fid = fopen(path,'a');
            fprintf(fid,'%s\n',line);
            fclose(fid);

            % show on screen
            fprintf('%s\n',line);
        end

        function logon(path)
            % logon([path])  Also write everything that is displayed to a file, default 'diary.log'
            %
            % It goes on until ez.logoff. An existing file is not replaced: the new text is added at its end.
            %
            % Example:
            %     ez.logon('analysis.log');
            %     disp('this is also in the file');
            %     ez.logoff();
            %
            % See also ez.logoff, ez.writeline

            if nargin<1, path='diary.log'; end
            diary(path);
            fprintf('log on at %s\n',ez.moment());
        end

        function logoff()
            % logoff()  Stop the log of ez.logon
            %
            % Example:
            %     ez.logoff()
            %
            % See also ez.logon

            fprintf('log off at %s\n',ez.moment());
            diary off;
        end

        function varargout = sleep(varargin)
            % sleep([seconds])  Wait. Without seconds, until a key is pressed
            %
            % seconds: could be a fraction, eg, 0.01 is 10 ms. A wrapper of pause()
            %
            % Example:
            %     ez.sleep(0.5)
            %     ez.sleep()

            [varargout{1:nargout}] = pause(varargin{:});
        end

        function result = moment(format)
            % moment([format])  The current time as text
            %
            % format: optional, default to 'yyyy-mm-dd_HH-MM-SS-FFF'
            %     yyyy    Year in full, 1990
            %     yy      Year in two digits, 02
            %     mmmm    Month using full name, March, December
            %     mmm     Month using first three letters, Mar, Dec
            %     mm      Month in two digits, 03, 12
            %     dddd    Day using full name, Monday, Tuesday
            %     ddd     Day using first three letters, Mon, Tue
            %     dd      Day in two digits, 05, 20
            %     d       Day using capitalized first letter, M, T
            %     HH      Hour in two digits (no leading zeros when AM or PM is used), 05, 5 AM
            %     MM      Minute in two digits, 12, 02
            %     SS      Second in two digits, 07, 59
            %     FFF     Millisecond in three digits, 057
            %     AM, PM  Converts from 24 hr to 12 hr, 3:45:02 PM
            %
            % Example:
            %     ez.moment()                % 2026-12-29_15-45-02-057
            %     ez.moment('yyyymmdd')      % 20261229
            %     ez.moment('HH:MM:SS PM')   %  3:45:02 PM

            if ~exist('format','var'); format = 'yyyy-mm-dd_HH-MM-SS-FFF'; end
            result = datestr(now, format);
        end
    end

    %% Values and text
    methods(Static)
        function result = ifelse(test,s1,s2)
            % ifelse(test, s1, s2)  s1 if the test is true, else s2
            %
            % s1 and s2 are both worked out before the test, so an error in either one stops the script.
            %
            % Example:
            %     ez.ifelse(3>2, 'yes', 'no')    % yes

            if test
                result = s1;
            else
                result = s2;
            end
            return;
        end

        function varargout = typeof(varargin)
            % typeof(x)  The type of a value, as class()
            %
            % Example:
            %     ez.typeof('abc')    % char
            %     ez.typeof(1:3)      % double
            %
            % See also ez.type

            [varargout{1:nargout}] = class(varargin{:});
        end

        function varargout = type(varargin)
            % type(x)  The same as ez.typeof
            %
            % Example:
            %     ez.type({1,2})    % cell
            %
            % See also ez.typeof

            [varargout{1:nargout}] = class(varargin{:});
        end

        function varargout = str(varargin)
            % str(x[, format])  A number as text
            %
            % format: as in fprintf, or the number of digits. A wrapper of num2str()
            % See http://www.mathworks.com/help/matlab/ref/num2str.html
            %
            % Example:
            %     ez.str(pi)            % 3.1416
            %     ez.str(pi, 8)         % 3.1415927
            %     ez.str(7, '%03d')     % 007
            %
            % See also ez.num, ez.join

            [varargout{1:nargout}] = num2str(varargin{:});
        end

        function result = num(x)
            % num(x)  Text as a number
            %
            % x: a string, also with several numbers. A number is returned as it is
            % Returns [] if the text is not a number.
            % The text is run as matlab code (str2num), so do not use it on text from others.
            %
            % Example:
            %     ez.num('3.5')                  % 3.5
            %     ez.num('1 23 6 21; 53:56')     %      1    23     6    21
            %                                    %     53    54    55    56
            %
            % See also ez.str

            if isnumeric(x)
                result = x;
            elseif ischar(x)
                result = str2num(x);
            else
                error('Unsupported Input Type');
            end
        end

        function varargout = len(varargin)
            % len(x)  The length of an array
            %
            % A wrapper of length(). For a matrix that is its longest side, and a warning reminds you.
            %
            % Example:
            %     ez.len([4 5 6])      % 3
            %     ez.len({'a','b'})    % 2

            % isvector works with cell too
            % isvector() better serves the purpose here than ndims()
            %   because ndims([1]) or ndims([1 2 3]) returns 2!
            %   treating as 1xn array, so two dims
            %   isemtpy() needed, because isvector([]) returns 0
            if (~isempty(varargin{:})) && (~isvector(varargin{:}))
                %   if  warning will print out stack trace
                %   which could be resouce-consuming if caught in a loop
                warning('length() called, but more than 2 dims found; make sure returned length is what you want in every situation');
            end
            [varargout{1:nargout}] = length(varargin{:});
        end

        function result = trim(x,varargin)
            % trim(s[, how, chars])  Remove extra spaces, or other characters
            %
            % s: a string, or a cell array of strings
            % how: 'left' only
            %      'right' only
            %      'both' left and right
            %      'all' (default) left and right, and merge several into one in the middle
            % chars: if not given (default), white space
            %        if given, remove this instead. It is a regular expression, so a backslash is '\\'
            %
            % Example:
            %     ez.trim('  Hi    buddy  ')            % 'Hi buddy'
            %     ez.trim('  Hi    buddy  ', 'left')    % 'Hi    buddy  '
            %     ez.trim('--a-b--', 'both', '-')       % 'a-b'
            %
            % See also ez.trimdir

            % nargin refers to all incoming args, not just the ones in varargin
            % in the case of (s), nargin = 1
            if nargin == 1
                how = 'all';
                chars = ' ';
            elseif nargin == 2
                how = varargin{1};
                chars = ' ';
            elseif nargin == 3
                how = varargin{1};
                chars = varargin{2};
            end % end if nargin

            if strcmp(chars,' '), chars='\s'; end

            if strcmp(how,'left')
                expression = sprintf('^(%s)+',chars);
            elseif strcmp(how,'right')
                expression = sprintf('(%s)+$',chars);
            elseif strcmp(how,'both')
                expression = sprintf('^(%s)+|(%s)+$',chars,chars);
            elseif strcmp(how,'all')
                expression = sprintf('(?<=[(%s)])(%s)*|^(%s)+|(%s)+$',chars,chars,chars,chars);
            else
                error('how must be ''left'', ''right'', ''both'' or ''all''');
            end % end if how

            result = regexprep(x, expression, '');
        end

        function result = join(sep,varargin)
            % join(sep, string1, string2, ...), join(sep, array)  Glue strings or an array together
            %
            % sep: what goes in between, '' for nothing. With an array, \t is a tab and \n a new line
            % string: a string, or a n*1 cell array of strings. Then the result is a cell array too, joined row by row
            % array: a cell array of strings and numbers, or numbers
            %
            % Example:
            %     ez.join('', 'string1', 'string2')                   % string1string2
            %     ez.join('|', {'a';'b'}, {'c';'d'})                  % {'a|c';'b|d'}
            %     ez.join(',', {'this','is','a','cell','array'})      % this,is,a,cell,array
            %     ez.join('_', [1,2,2])                               % 1_2_2
            %     ez.join('\t', {1,2,2,'string'})                     % with tabs
            %
            % See also ez.joinpath, ez.str

            if nargin < 2
                error('Give me more inputs');
            elseif nargin == 2
                result = joinarray(varargin{1},sep);
            elseif any(cellfun(@iscell,varargin))
                parts = samerows(varargin);
                result = cell(size(parts,1),1);
                for i = 1:size(parts,1), result{i} = ez.join(sep,parts{i,:}); end
            else
                result = varargin{1};
                for i = 2:length(varargin)
                    result = [result sep varargin{i}];
                end
            end
        end

        function varargout = makenames(varargin)
            % makenames(names)  Turn text into valid names of variables
            %
            % names: a string, or a cell array of strings. A wrapper of matlab.lang.makeValidName()
            %
            % Example:
            %     ez.makenames('reaction time (ms)')    % reactionTime_ms_
            %     ez.makenames({'1st','a.b'})           % {'x1st','a_b'}
            %
            % See also ez.header

            [varargout{1:nargout}] = matlab.lang.makeValidName(varargin{:});
        end
    end

    %% Arrays, cells and structs
    methods(Static)
        function result = replace(cellArray, item, replacement)
            % replace(cellArray, item, replacement)  Replace all occurrences of an item in a cell array
            %
            % cellArray: numbers, strings or mixed, any dimensions. An array of numbers is fine too
            % item: a number, a string, or an (anonymous) function that is true for what to replace
            % Returns the changed cell array, always n*1. The passed-in array is NOT changed.
            %
            % Example:
            %     ez.replace({0,-1,1}, @(x) x~=0, 0)            % {0;0;0}
            %     ez.replace({0,-1,1}, -1, 0)                   % {0;0;1}
            %     ez.replace({'c','a','cat'}, 'cat', 'tom')     % {'c';'a';'tom'}, the whole string must be the same
            %     ez.replace({'cat','bat','sit'}, @(x) isempty(regexp(x,'[bc]at')), 'tom')    % {'cat';'bat';'tom'}
            %
            % See also ez.remove

            [result, found] = finditem(cellArray, item);
            result(found) = {replacement};
        end

        function result = remove(cellArray, item)
            % remove(cellArray, item)  Remove all occurrences of an item from a cell array
            %
            % cellArray, item: as in ez.replace
            % Returns a n*1 cell array. The passed-in array is NOT changed.
            %
            % Example:
            %     ez.remove({0,-1,1}, @(x) x~=0)          % {0}
            %     ez.remove({0,-1,1}, -1)                 % {0;1}
            %     ez.remove({'c','a','cat'}, 'cat')       % {'c';'a'}, the whole string must be the same
            %     files = {'VR1.nii','T1.nii'};
            %     ez.remove(files, @(x) isempty(regexp(x,'VR')))    % {'VR1.nii'}
            %
            % See also ez.replace, ez.setdiff

            [result, found] = finditem(cellArray, item);
            result = result(~found);
        end

        function [res] = matchn(nx1,indexn)
            % matchn(x, order)  Reorder each group of n elements
            %
            % x: a nx1 cell array or matrix, originally designed for ez.lsd() results. Its length must be a multiple of n
            % order: the new order inside a group, eg, [1 4 2 3] for groups of 4
            %
            % Example:
            %     ez.matchn((1:8)', [1 4 2 3])    % [1 4 2 3 5 8 6 7]'
            %
            % See also ez.lsd

           ind = bsxfun(@plus,indexn',[1:length(indexn):length(nx1)]-1);
           ind = ind(:);
           res = nx1(ind);
        end

        function varargout = unique(varargin)
            % unique(x)  The different values, sorted
            %
            % x: an array, or a cell array of strings
            % Results are as before R2012b (option 'legacy' of matlab), also in new versions.
            %
            % Example:
            %     ez.unique([3 1 3 2])                  % [1 2 3]
            %     [values, last] = ez.unique([3 1 3])   % last: where each value is the last time, [2 3]
            %
            % See also ez.union, ez.intersect, ez.setdiff, ez.setxor, ez.ismember

            varargin = legacize(varargin);
            [varargout{1:nargout}] = unique(varargin{:});
        end

        function varargout = union(varargin)
            % union(a, b)  Values in a or b
            %
            % a, b: arrays, or cell arrays of strings. The result is sorted, with no repetitions
            % Results are as before R2012b (option 'legacy' of matlab), also in new versions.
            %
            % Example:
            %     ez.union([3 1], [1 2])    % [1 2 3]
            %
            % See also ez.unique, ez.intersect, ez.setdiff, ez.setxor, ez.ismember

            varargin = legacize(varargin);
            [varargout{1:nargout}] = union(varargin{:});
        end

        function varargout = intersect(varargin)
            % intersect(a, b)  Values in both
            %
            % a, b: arrays, or cell arrays of strings. The result is sorted, with no repetitions
            % Results are as before R2012b (option 'legacy' of matlab), also in new versions.
            %
            % Example:
            %     ez.intersect([3 1 2], [2 3 4])    % [2 3]
            %
            % See also ez.unique, ez.union, ez.setdiff, ez.setxor, ez.ismember

            varargin = legacize(varargin);
            [varargout{1:nargout}] = intersect(varargin{:});
        end

        function varargout = setdiff(varargin)
            % setdiff(a, b)  Values in a but not in b
            %
            % a, b: arrays, or cell arrays of strings. The result is sorted, with no repetitions
            % Results are as before R2012b (option 'legacy' of matlab), also in new versions.
            %
            % Example:
            %     ez.setdiff([3 1 2], [2 4])    % [1 3]
            %
            % See also ez.unique, ez.union, ez.intersect, ez.setxor, ez.ismember

            varargin = legacize(varargin);
            [varargout{1:nargout}] = setdiff(varargin{:});
        end

        function varargout = setxor(varargin)
            % setxor(a, b)  Values in only one of them
            %
            % a, b: arrays, or cell arrays of strings. The result is sorted, with no repetitions
            % These are the values that are not in ez.intersect(a, b).
            % Results are as before R2012b (option 'legacy' of matlab), also in new versions.
            %
            % Example:
            %     ez.setxor([3 1 2], [2 4])    % [1 3 4]
            %
            % See also ez.unique, ez.union, ez.intersect, ez.setdiff, ez.ismember

            varargin = legacize(varargin);
            [varargout{1:nargout}] = setxor(varargin{:});
        end

        function varargout = ismember(varargin)
            % ismember(a, b)  Whether each value of a is in b
            %
            % a, b: arrays, or cell arrays of strings. a can also be one string
            % Returns an array of 0/1 as large as a.
            % Results are as before R2012b (option 'legacy' of matlab), also in new versions.
            %
            % Example:
            %     ez.ismember([3 1 2], [2 3])         % [1 0 1]
            %     ez.ismember('cat', {'cat','dog'})   % 1
            %
            % See also ez.unique, ez.union, ez.intersect, ez.setdiff, ez.setxor

            varargin = legacize(varargin);
            [varargout{1:nargout}] = ismember(varargin{:});
        end

        function result = compare(S1, S2)
            % compare(S1, S2)  Whether two structs are equal, with a report
            %
            % Returns 0/1, and displays what is different.
            %
            % Notes:
            %     1. '' and [] are different, though both are empty.
            %     2. The order in which the fields of each structure were created is ignored.
            %     3. NaN is equal to NaN.
            %
            % Example:
            %     A.x = 1; A.y = 'a';
            %     B.y = 'a'; B.x = 2;
            %     ez.compare(A, B)    % 0
            %
            % See also ez.printstruct

            result = structcmp(S1,S2,'report','on','EqualNans','on','IgnoreSorting','on','IsRecursiveCall','no');
        end

        function varargout = printstruct(S, varargin)
            % printstruct(S[, option, value, ...])  Print what is in a struct
            %
            % S: a struct, an array of structs, or a cell array of structs
            % If a result is asked, it is a cell array with the lines, and nothing is displayed.
            %
            % Options:
            %     nlevels         N levels to print. If negative (default), all levels printed
            %     nindent         number of tab indents for each line of printed struct, default 0
            %     structname      top level name (if empty, variable name will be used)
            %     printcontents   flag to print field values/contents as well, default 1
            %     sortfields      flag to sort fields within each dtype (by level), default 1
            %     maxarraylength  for fields containing arrays, sets max number of values to print, default 75.
            %                     Values of a 2D (m,n) array are printed if the number of elements (mxn)
            %                     is less than or equal to it. Ignored if printcontents is 0
            %
            % Example:
            %     S.name = 'a'; S.data.values = 1:3;
            %     ez.printstruct(S)
            %     ez.printstruct(S, 'sortfields', 1, 'nlevels', 2, 'printcontents', 0, 'nindent', 3)
            %     lines = ez.printstruct(S, 'maxarraylength', 100);
            %
            % See also ez.compare, ez.v2m

            % ---------------------- Copyright (C) 2015 Bob Spunt ----------------------
            %  Created:  2015-08-13
            %  Email:    spunt@caltech.edu
            %
            %  This is a minor adaptation of the File Exchange contribution "Structure
            %  outline" written by B. Roossien <roossien@ecn.nl> and available here:
            %  http://mathworks.com/matlabcentral/fileexchange/13500-structure-outline
            %  copied from
            %  https://github.com/spunt/printstruct
            %  https://www.mathworks.com/matlabcentral/fileexchange/52573
            %  other solutions:
            %  https://www.mathworks.com/matlabcentral/fileexchange/13831
            %  https://www.mathworks.com/matlabcentral/fileexchange/32879
            % __________________________________________________________________________
            def = { ...
                'nlevels',              -1,             ...
                'printcontents',         1,             ...
                'nindent',               0,             ...
                'structname',           '',             ...
                'sortfields',           1,              ...
                'maxarraylength',       75              ...
                };
            vals = setargs(def, varargin);
            if nargin==0, mfile_showhelp; fprintf('\t| - VARARGIN DEFAULTS - |\n'); disp(vals); return; end
            if iscell(S)
                if all(cellfun(@isstruct, S))
                    fprintf(' - detected cell array of structs. printing iteratively...\n\n');
                end
            else
                S = {S};
            end
            if nlevels==0, nlevels = -1; end;
            if isempty(structname), structname = inputname(1); end
            pS = [];
            for i = 1:length(S)
                cS = S{i};
                if sortfields, cS = orderfields(cS); end
                if length(cS)==1
                    str = recFieldPrint(cS, nindent, nlevels, printcontents, maxarraylength, structname, sortfields);
                    str = [cellstr(structname); str];
                else
                    str = [];
                    for i = 1:length(cS)
                        tmpstr = recFieldPrint(cS(i), nindent, nlevels, printcontents, maxarraylength, structname, sortfields);
                        str = [str; cellstr(sprintf('%s(%d)', structname, i)); tmpstr];
                        if i<length(cS), str = [str; {' '}]; end
                    end
                end

                if nargout==0
                    for i = 1:length(str), disp(cell2mat(str(i, 1))); end
                else
                    pS = [pS; str];
                    varargout{1} = pS;
                end
            end
        end % end fun
    end

    %% Paths
    methods(Static)
        function result = cwd()
            % cwd()  The current folder
            %
            % Example:
            %     folder = ez.cwd();
            %
            % See also ez.csd, ez.cd

            result  = pwd;
        end

        function result = pwd()
            % pwd()  The same as ez.cwd
            %
            % Example:
            %     folder = ez.pwd();
            %
            % See also ez.cwd

            result  = pwd;
        end

        function result = csd()
            % csd()  The folder of the script that calls it (current script dir)
            %
            % In the command window, it is the current folder.
            % See http://www.mathworks.com/access/helpdesk/help/techdoc/ref/mfilename.html
            %
            % Example:
            %     data = ez.joinpath(ez.csd(), 'data');    % the folder data next to this script
            %
            % See also ez.csf, ez.cwd, ez.stepfolder

            result = callerfolder();
        end

        function result = csf()
            % csf()  The name of the script that calls it, without folder and extension
            %
            % In the command window, it is ''.
            %
            % Example:
            %     ez.logon([ez.csf() '.log'])    % a log with the name of this script
            %
            % See also ez.csd

            try
                theStacks = dbstack('-completenames');
                theStack = theStacks(2);
                [folder, name, ext] = fileparts(theStack.file);
                result = name;
            catch
                result = '';
            end
        end

        function varargout = cd(path)
            % cd([path])  Change folder. Without a path, to the folder of the script that calls it
            %
            % Returns the folder before, if asked.
            %
            % Example:
            %     ez.cd()               % in a script: the same as ez.cd(ez.csd())
            %     old = ez.cd('..');
            %     ez.cd(old);
            %
            % See also ez.cwd, ez.csd, ez.cf

            if nargin<1
                theStacks = dbstack('-completenames');
                if length(theStacks)<2, path = pwd; else path = fileparts(theStacks(2).file); end
            end
            old = cd(path);
            if nargout, varargout{1} = old; end
        end

        function cf()
            % cf()  Change to the folder in the front window of Finder, or of xplorer2 on Windows
            %
            % It is an error if no folder is open there, and on Linux.
            %
            % Example:
            %     ez.cf()
            %
            % See also ez.cd, ez.open

            if ismac
                [status,folder] = system('osascript -e ''tell application "Finder" to return the POSIX path of (target of window 1 as alias)''');
                if status~=0, folder = ''; end
                app = 'Finder';
            elseif ispc
                folder = xplorerfolder();
                app = 'xplorer2';
            else
                error('ez.cf works on macOS and Windows only');
            end
            folder = strtrim(folder);
            if isempty(folder) || ~isfolderpath(folder), error('No folder is open in %s', app); end
            cd(folder);
            fprintf('Start working in %s\n', pwd);
        end

        function [folder, projFolder] = stepfolder(step)
            % [folder, projFolder] = stepfolder(step)  The folder of another step of a project, eg, 02Slicing
            %
            % For a script in a step folder: under a project folder, there might be 01Original, 02Slicing, 03Motion...
            %
            % step: regex of the folder, eg, '01'. If multiple match, only the first matched
            %       or an integer: -1 (default) one step backward, +2 two steps forward, 2 (same as +2)
            % folder: target folder path
            % projFolder: project folder path
            %
            % Example:
            %     % in a script in the folder 02Slicing
            %     ez.stepfolder(-1)          % .../01Original
            %     ez.stepfolder('Motion')    % .../03Motion
            %
            % See also ez.csd, ez.lsd

            if nargin<1, step=-1; end
            csd = callerfolder();
            projFolder = ez.parentdir(csd);
            if ischar(step)
                steps = ez.lsd(projFolder,'regex',step);
                if isempty(steps), error('There is no folder %s in %s', step, projFolder); end
                target = steps{1};
            else
                steps = ez.lsd(projFolder,'regex','^\d\d'); % a cell of all folders like 01Original, 06Set
                [~, target, ext] = ez.splitpath(csd);
                target = [target ext];
                current = find(strcmp(steps,target));
                if ~isempty(current)
                    if current+step<1 || current+step>numel(steps), error('There is no step %+d from %s', step, target); end
                    target = steps{current+step};
                end
            end
            folder = ez.joinpath(projFolder,target);
        end

        function result = whichdir(name)
            % whichdir(name)  The folder of a file in the search path, '' if there is none
            %
            % name: if it does not include an extension, it is the name of an m-file, i.e. having extension '.m'
            %
            % Example:
            %     ez.whichdir('ez')    % where ez.m is
            %
            % See also ez.addpath, ez.csd

            if ~any(name=='.'), name = [name '.m']; end
            result = fileparts(which(name));
        end

        function varargout = addpath(varargin)
            % addpath(path, ...)  Add folders to the search path
            %
            % A wrapper of addpath(). It lasts until matlab is closed, or use savepath.
            % See http://www.mathworks.com/help/matlab/ref/addpath.html
            %
            % Example:
            %     ez.addpath(ez.joinpath(ez.csd(), 'functions'))
            %     ez.addpath(genpath('functions'))    % also its subfolders
            %
            % See also ez.whichdir

            [varargout{1:nargout}] = addpath(varargin{:});
        end

        function varargout = fullpath(varargin)
            % fullpath(path)  The full path
            %
            % path: a string, or a cell array of strings. It does not need to exist
            %
            % Example:
            %     ez.fullpath('data/../a.txt')    % a.txt in the current folder
            %
            % See also ez.parentdir, ez.joinpath

            [varargout{1:nargout}] = GetFullPath(varargin{:});
        end

        function result = parentdir(path)
            % parentdir(path)  The folder that contains a file or folder
            %
            % Returns a full path, no matter whether it exists or not,
            % and no matter whether the path has a trailing filesep / \
            %
            % Example:
            %     ez.parentdir('/data/sub1/')         % /data
            %     ez.parentdir('/data/sub1/a.nii')    % /data/sub1
            %
            % See also ez.pr, ez.splitpath

            result = fileparts(fullpathof(path));
        end

        function varargout = pr(varargin)
            % pr(path)  The same as ez.parentdir
            %
            % Example:
            %     ez.pr('/data/sub1')    % /data
            %
            % See also ez.parentdir

            [varargout{1:nargout}] = ez.parentdir(varargin{:});
        end

        function varargout = splitpath(varargin)
            % [folder, name, ext] = splitpath(path)  Split a path
            %
            % path: a string, or a n*1 cell array of strings. Then the results are cell arrays too
            % No matter whether the path has a trailing filesep / \
            %
            % Example:
            %     [folder, name, ext] = ez.splitpath('/data/sub1/a.nii')
            %     % folder = /data/sub1, name = a, ext = .nii
            %     [folder, name, ext] = ez.splitpath('/home/jsmith/.cshrc')
            %     % folder = /home/jsmith, name is empty, ext = .cshrc
            %
            % See also ez.sp, ez.joinpath, ez.parentdir

            % a wrapper of fileparts()

            % http://www.mathworks.com/help/matlab/ref/fileparts.html
            % ref: http://stackoverflow.com/questions/4895556/how-to-wrap-a-function-using-varargin-and-varargout
            path = varargin{:};
            % vectorization, recursive call using cellfun
            if strcmp(class(path),'cell')
                [varargout{1:nargout}] = cellfun(@(e) ez.splitpath(e),path,'UniformOutput',false);
                return;
            end
            % trim path first
            if isempty(path)
                path=[];
            else
                path = strtrim(path);  % remove leading and trailing white spaces
                path = regexprep(path,'(?<=.)[/\\]+$','');
            end
            % trim finishes
            [varargout{1:nargout}] = fileparts(path);
        end

        function varargout = sp(varargin)
            % sp(path)  The same as ez.splitpath
            %
            % Example:
            %     [folder, name, ext] = ez.sp('/data/sub1/a.nii')
            %
            % See also ez.splitpath

            [varargout{1:nargout}] = ez.splitpath(varargin{:});
        end

        function varargout = joinpath(varargin)
            % joinpath(part1, part2, ...)  Join the parts of a path
            %
            % part: a string, or a n*1 cell array of strings. Then the result is a cell array too, joined row by row
            % Conceptually equivalent to [part1 filesep part2 filesep ... filesep partN],
            % but it works regardless whether a part has a trailing filesep or not (e.g. a/b or a/b/)
            %
            % Example:
            %     ez.joinpath('data', 'sub1/', 'a.nii')                % data/sub1/a.nii
            %     ez.joinpath('data', {'a';'b'}, {'a1';'b1'})          % {'data/a/a1'; 'data/b/b1'}
            %
            % See also ez.jp, ez.splitpath, ez.join

            % http://www.mathworks.com/help/matlab/ref/fullfile.html
            if any(cellfun(@iscell,varargin))
                parts = samerows(varargin);
                result = cell(size(parts,1),1);
                for i = 1:size(parts,1), result{i} = fullfile(parts{i,:}); end
                varargout{1} = result;
            else
                varargout{1} = fullfile(varargin{:});
            end
        end

        function varargout = jp(varargin)
            % jp(part1, part2, ...)  The same as ez.joinpath
            %
            % Example:
            %     ez.jp('data', 'a.nii')    % data/a.nii
            %
            % See also ez.joinpath

            [varargout{1:nargout}] = ez.joinpath(varargin{:});
        end

        function result = trimdir(path)
            % trimdir(path)  Remove spaces around a path, and / or \ at its end
            %
            % path: a string, or a cell array of strings
            %
            % Example:
            %     ez.trimdir(' /data/sub1/ ')    % /data/sub1
            %
            % See also ez.trim

            % vectorization, recursive call using cellfun
            if strcmp(class(path),'cell')
                result = cellfun(@(e) ez.trimdir(e),path,'UniformOutput',false);
                return;
            end
            if isempty(path)
                result = '';
            else
                result = strtrim(path);  % remove leading and trailing white spaces
                result = regexprep(result,'(?<=.)[/\\]+$','');
            end
        end

        function result = isdirlike(path)
            % isdirlike(path)  Whether a path looks like a folder: it has no extension
            %
            % No matter whether it exists or not. So a folder v1.2 looks like a file.
            %
            % Example:
            %     ez.isdirlike('data/sub1')     % 1
            %     ez.isdirlike('data/a.nii')    % 0
            %
            % See also ez.isfilelike, ez.isdir

            [~, ~, ext] = fileparts(path);
            result = isempty(ext);
        end

        function result = isfilelike(path)
            % isfilelike(path)  Whether a path looks like a file: it has an extension
            %
            % No matter whether it exists or not. So a file README does not look like one.
            %
            % Example:
            %     ez.isfilelike('data/a.nii')    % 1
            %
            % See also ez.isdirlike, ez.isfile

            result = ~ez.isdirlike(path);
        end

        function result = isfile(path)
            % isfile(path)  Whether a file exists
            %
            % It does not support wildcards: ez.exists does. A folder is not a file.
            %
            % Example:
            %     if ~ez.isfile('data.csv'), ez.error('There is no data.csv'); end
            %
            % See also ez.isdir, ez.exists, ez.isfilelike

            result = isthere(fullpathof(path)) && ~isfolderpath(path);
        end

        function result = isdir(path)
            % isdir(path)  Whether a folder exists
            %
            % It does not support wildcards: ez.exists does.
            %
            % Example:
            %     ez.isdir('data')
            %
            % See also ez.isfile, ez.exists, ez.isdirlike

            result = isfolderpath(path);
        end

        function result = exists(path)
            % exists(path)  Whether a file or folder exists
            %
            % path: supports the wildcards * and ?
            % It looks only at this path, not in the search path of matlab.
            %
            % Example:
            %     ez.exists('data')
            %     ez.exists('data/*.nii')    % whether there is any
            %
            % See also ez.isfile, ez.isdir, ez.ls

            result = ~isempty(existing(path, false));
        end
    end

    %% Files and folders
    methods(Static)
        function result = ls(varargin)
            % ls([pattern, folder, option, value, ...])  List the files in a folder
            %
            % pattern: names with the wildcards * and ?, default '*'
            % folder: default the current folder
            % Returns a nx1 cell of the files, without the folders: ez.lsd lists those.
            %
            % Options:
            %     folder    the folder, by name instead of as the second argument
            %     regex     names that match a regular expression, case sensitive
            %     full      true (default) for full paths, false for only the names
            %     hidden    true for also names that start with a dot, eg, .DS_Store. Default false
            %
            % Notes:
            %     1. Nothing found gives an empty cell, also for a misspelled folder: ez.ls('Downlods') looks for a file with that name.
            %     2. ez.ls('folder','Downlods') is an error.
            %
            % Example:
            %     ez.ls()                                all files in the current folder
            %     ez.ls('*.csv')                         in the current folder
            %     ez.ls('*.csv', '~/Downloads')          in another folder; the same as ez.ls('~/Downloads/*.csv')
            %     ez.ls('~/Downloads')                   all files in it
            %     ez.ls('regex','nii$')                  names that end with nii
            %     ez.ls('~/Downloads','regex','nii$')    in another folder; the same as ez.ls('regex','nii$','folder','~/Downloads')
            %     ez.ls('*.csv', 'full',false)           only the names
            %
            % See also ez.fls, ez.lsd, ez.exists

            result = listing(varargin, false, false, true);
        end

        function result = fls(varargin)
            % fls([pattern, folder, option, value, ...])  List the files in a folder and all its subfolders
            %
            % Arguments, options (folder, regex, full, hidden) and result are as in ez.ls.
            % hidden: also files whose name, or whose subfolder's name, starts with a dot
            %
            % Example:
            %     ez.fls('*.nii')                       all of them under the current folder
            %     ez.fls('*.nii', 'data')               under another folder
            %     ez.fls('data', 'regex','^sub\d+')     names that match a regular expression
            %
            % See also ez.ls, ez.lsd

            result = listing(varargin, false, true, true);
        end

        function result = lsd(varargin)
            % lsd([pattern, folder, option, value, ...])  List the folders in a folder
            %
            % Arguments, options (folder, regex, full, hidden) and result are as in ez.ls,
            % but by default it gives the names only.
            %
            % Example:
            %     ez.lsd()                            all folders in the current folder
            %     ez.lsd('sub*', 'data')              in another folder
            %     ez.lsd('data', 'regex','^\d\d')     names that match a regular expression
            %     ez.lsd('sub*', 'full',true)         full paths
            %
            % See also ez.ls, ez.fls, ez.matchn

            result = listing(varargin, true, false, false);
        end

        function [path, status] = mkdir(path,print2scr)
            % [path, status] = mkdir(path[, print2scr])  Make a folder
            %
            % path: absolute or relative, a string or a cell array of strings
            % print2scr: true (default) to display what was created, or false
            % Returns the path and true.
            %
            % Notes:
            %     1. It creates all necessary parent folders (e.g. 'a/b/c', creates a b for c).
            %     2. If the folder exists, it does nothing and returns true. If a file has this name, error.
            %
            % Example:
            %     ez.mkdir('results/figures')
            %     ez.mkdir({'sub1','sub2'}, false)
            %
            % See also ez.rm, ez.isdir

            ez.setdefault({'print2scr',true});
            folders = cellstr(path);
            for i = 1:numel(folders)
                folder = fullpathof(folders{i});
                if isfolderpath(folder), continue; end
                if isthere(folder), error('A file has this name: %s', folder); end
                [ok,msg] = mkdir(folder);
                if ~ok, error('Cannot create %s: %s', folder, msg); end
                if print2scr, disp([folders{i} ' created']); end
            end
            status = true;
        end

        function rm(path)
            % rm(path)  Remove files and folders for good
            %
            % path: a string or a cell array of strings. Supports the wildcards * and ?,
            %       but a name that exists exactly as written comes first
            %
            % Notes:
            %     1. It removes folders with all that is in them, without asking, and not to the trash.
            %     2. If a path does not exist, nothing happens.
            %     3. Of a link, only the link is removed, not what it points to.
            %
            % Example:
            %     ez.rm('old.txt')
            %     ez.rm({'temp','*.tmp'})
            %
            % See also ez.mv, ez.mkdir

            items = existing(path, false);
            for i = 1:numel(items)
                item = items{i};
                if isunix
                    % rmdir could follow a link, and delete has its own wildcards
                    [status,msg] = system(['rm -rf ' shellquote(item)]);
                    if status~=0, error('Cannot remove %s: %s', item, msg); end
                elseif isfolderpath(item)
                    [ok,msg] = rmdir(item, 's');
                    if ~ok, error('Cannot remove %s: %s', item, msg); end
                else
                    delete(item);
                end
            end
        end

        function varargout = cp(src, dest)
            % cp(src, dest)  Copy files and folders
            %
            % src: a string or a cell array of strings. Supports the wildcards * and ?, no match does nothing
            % dest: the new name, or the folder to copy into
            % Returns true, if asked.
            %
            %                                    b is new             b is a folder
            % ez.cp('a.txt','b')                 b/a.txt              b/a.txt
            % ez.cp('a.txt','b.txt')             b.txt, an existing file is replaced
            % ez.cp('a','b'), a is a folder      b is a copy of a     b/a
            % ez.cp('a','b/'), a is a folder     b/a                  b/a
            %
            % Notes:
            %     1. Missing folders are made. End the name of a new folder with / if it has a dot, eg, 'v1.2/'
            %     2. Several sources need a folder. Two cell arrays of the same length pair up.
            %     3. A source that does not exist is an error, and so is a folder that is there already: folders are never merged.
            %     4. All checks come first, so such an error changes nothing.
            %
            % Example:
            %     ez.cp('Projects/my*', '../newProjects/')
            %     ez.cp({'a.txt';'b.txt'}, 'folder')
            %     ez.cp({'a.txt';'b.txt'}, {'c.txt';'d.txt'})
            %     ez.cp(ez.ls('patha','regex','^filea.+[.]csv$'), 'pathb')
            %
            % See also ez.mv, ez.rn, ez.lns

            pairs = plancopy(src, dest, true);
            for i = 1:size(pairs,1), transfer(@copyfile, pairs{i,:}); end
            if nargout, varargout{1} = true; end
        end

        function varargout = mv(src, dest)
            % mv(src, dest)  Move files and folders
            %
            %                                    b is new             b is a folder
            % ez.mv('a.txt','b')                 b/a.txt              b/a.txt
            % ez.mv('a.txt','b.txt')             b.txt, an existing file is replaced
            % ez.mv('a','b'), a is a folder      a becomes b          b/a
            % ez.mv('a','b/'), a is a folder     b/a                  b/a
            %
            % Notes:
            %     1. ez.mv('a.txt','folder') is an error if folder/a.txt exists. To replace it, write ez.mv('a.txt','folder/a.txt')
            %     2. All else is as in ez.cp.
            %
            % Example:
            %     ez.mv('*.csv', 'data')
            %     ez.mv('a.txt', 'data/b.txt')
            %
            % See also ez.cp, ez.rn

            pairs = plancopy(src, dest, false);
            for i = 1:size(pairs,1), transfer(@movefile, pairs{i,:}); end
            if nargout, varargout{1} = true; end
        end

        function varargout = rn(src, dest)
            % rn(src, dest)  Rename a file or folder
            %
            % src, dest: strings, or two cell arrays of the same length
            % Returns true, if asked.
            %
            % Notes:
            %     1. src must exist, and src and dest cannot be the same, otherwise error.
            %     2. The folder of dest must exist already, otherwise error.
            %     3. If dest is an existing folder, src moves into it.
            %     4. If src and dest are both files, dest is overwritten without asking.
            %
            % Example:
            %     ez.rn('a', 'b')
            %     ez.rn({'a.txt','b.txt'}, {'1.txt','2.txt'})
            %
            % See also ez.mv, ez.cp

            dest = cellstr(dest);
            if numel(dest)>1
                src = cellstr(src);
                if numel(src)~=numel(dest), error('src and dest must have the same length'); end
            else
                src = existing(src, true);
                dest = repmat(dest, 1, numel(src));
            end
            pairs = cell(0,2);
            for i = 1:numel(src)
                items = existing(src{i}, true);
                target = fullpathof(dest{i});
                for j = 1:numel(items)
                    if strcmp(items{j},target), error('This is the same name: %s', target); end
                    % a to A is a new name, also where upper and lower case are the same
                    if isfolderpath(target) && ~strcmpi(items{j},target)
                        pairs = [pairs; plancopy(items{j}, target, false)];
                    elseif ~isfolderpath(fileparts(target))
                        error('Destination parent folder does not exist: %s', fileparts(target));
                    else
                        pairs = [pairs; {items{j}, target}];
                    end
                end
            end
            checktargets(pairs);
            for i = 1:size(pairs,1), transfer(@movefile, pairs{i,:}); end
            if nargout, varargout{1} = true; end
        end

        function [status,result] = lns(src,dest)
            % [status, result] = lns(src, dest)  Make a soft link, not on Windows
            %
            % src: what the link points to. It must exist
            % dest: the link, which must be new. When dest is a folder, the link goes inside
            %
            % Example:
            %     ez.lns('/data/sub1', 'sub1')
            %
            % See also ez.cp

            if ispc, error('ez.lns does not work on Windows'); end
            src = existing(src, true);
            if numel(src)~=1, error('src must be one file or folder'); end
            dest = fullpathof(dest);
            if isfolderpath(dest), dest = fullfile(dest, nameof(src{1})); end
            if isthere(dest), error('This exists already: %s', dest); end
            [status,result] = system(['ln -s ' shellquote(src{1}) ' ' shellquote(dest)]);
            if status~=0, error('Cannot create the link %s: %s', dest, result); end
        end

        function lines = readlines(path)
            % readlines(path)  Read a text file into a nx1 cell, one line each
            %
            % Spaces at the end of a line, and the newline character, are removed.
            %
            % Example:
            %     lines = ez.readlines('log.txt');
            %     lines{1}
            %
            % See also ez.writeline, ez.csv2cell

            fid = fopen(path);
            if fid<0, error('Cannot read %s', path); end
            closing = onCleanup(@() fclose(fid));
            lines = {};
            line = fgetl(fid);
            while ischar(line)
                lines{end+1,1} = ez.trim(line,'right');
                line = fgetl(fid);
            end
        end
    end

    %% System
    methods(Static)
        function res = getos()
            % getos()  'mac', 'linux' or 'windows'
            %
            % Example:
            %     if strcmp(ez.getos(), 'mac'), disp('This is a Mac'); end
            %
            % See also ez.run

            if ismac
                res = 'mac';
            elseif isunix
                res = 'linux';
            elseif ispc
                res = 'windows';
            else
                res = '';
            end
        end

        function [status,result] = run(cmd,print2scr)
            % [status, result] = run(cmd[, print2scr])  Run a command of the operating system
            %
            % cmd: a string, as in Terminal
            % print2scr: true (default) to also display the output, or false
            % status: 0 if all went well. result: the output as text
            %
            % Example:
            %     ez.run('ls -l');
            %     [status, result] = ez.run('whoami', false);
            %
            % See also ez.open, ez.getos

            ez.setdefault({'print2scr',true});
            if print2scr
                % '-echo' also displays (echoes) the command output in the MATLAB Command Window
                [status,result] = system(cmd,'-echo');
            else
                [status,result] = system(cmd);
            end
        end

        function open(path)
            % open(path)  Open a file or folder with its default program, outside matlab
            %
            % Example:
            %     ez.open('Fig.pdf')
            %     ez.open(pwd)    % in Finder or Explorer
            %
            % See also ez.sedit, ez.run

            if ispc
                winopen(path);
            elseif ismac
                system(['open ' shellquote(path)]);
            else
                system(['xdg-open ' shellquote(path) ' &']);
            end
        end

        function sedit(path)
            % sedit([path])  Open Sublime Text, macOS only
            %
            % path: a file, or the name of a function in the search path of matlab
            %
            % Example:
            %     ez.sedit('notes.txt')
            %     ez.sedit('ez')
            %     sedit ez              % after the first time, the name alone is enough
            %
            % See also ez.open, ez.shortcut

            if ~ismac, error('ez.sedit works on macOS only'); end
            command = 'open -a "Sublime Text"';
            if nargin
                file = path;
                if ~ez.exists(file), file = which(path); end
                if ~ez.exists(file), error('There is no file or function %s', path); end
                command = [command ' ' shellquote(fullpathof(file))];
            end
            [status,msg] = system(command);
            if status~=0, error('Cannot open Sublime Text: %s', msg); end
            % without a shortcut, eg, if the folder is read-only, it works as well
            try, ez.shortcut(); catch, end
        end

        function gmail(to, subject, body, sender, email, password)
            % gmail(to, subject, body, sender, email, password)  Send an email with Gmail
            %
            % to: a string, or a cell array of strings for several people
            % subject, body: strings. In body, 10 is a new line, eg, ['line1' 10 'line2']
            % sender: who it is from, eg, 'Sender Name <c@gmail.com>'
            % email, password: to sign in. The password is an app password of the Google account
            %
            % Do not write the password in a script that others can read.
            %
            % Example:
            %     password = getenv('GMAIL_PASSWORD');
            %     ez.gmail('a@b.com', 'greetings', ['line1' 10 'line2'], 'Sender Name <c@gmail.com>', 'c@gmail.com', password);

            setpref('Internet','E_mail',sender);
            setpref('Internet','SMTP_Server','smtp.gmail.com');
            setpref('Internet','SMTP_Username',email);
            setpref('Internet','SMTP_Password',password);
            % the preferences are a readable file, so do not leave the password there
            forgetting = onCleanup(@() rmpref('Internet','SMTP_Password'));

            props = java.lang.System.getProperties;
            props.setProperty('mail.smtp.auth','true');
            props.setProperty('mail.smtp.socketFactory.class', ...
                              'javax.net.ssl.SSLSocketFactory');
            props.setProperty('mail.smtp.socketFactory.port','465');

            sendmail(to,subject,body);
        end
    end

    %% Dialogs
    methods(Static)
        function Alert(msg)
            % Alert(msg)  Show a message and wait
            %
            % msg: a string, or a cell array with one string for each line
            % The script pauses until the window is closed.
            %
            % Example:
            %     ez.Alert('All done')
            %     ez.Alert({'Message line 1';'Message line 2'})
            %
            % See also ez.Confirm, ez.error

            uiwait(warndlg(msg,'Alert!','modal'));

            % % no-modal dialogue. script still continues without waiting for user response.
            % % if displaying a second alert without closing the first one, both are shown.
            % warndlg(msg,'Alert!');
        end

        function result = Confirm(msg)
            % Confirm(msg)  Ask Yes or No
            %
            % msg: a string, or a cell array with one string for each line
            % Returns true (only when Yes pressed) or false (anything else).
            % Closing the window does not raise an error (i.e. not like the other dialogs).
            %
            % Example:
            %     if ~ez.Confirm('Replace the old results?'), return; end
            %
            % See also ez.Alert, ez.Inputs

            button = questdlg(msg,'Question?','Yes','No','No');
            switch button
                case 'Yes'
                    result = true;
                otherwise
                    result = false;
            end
            % if (~result); error('MATLAB:UNIQUE:NotEnoughInputs','++++++++++++++++++++++++++++++++++++++++\nUser canceled. Raise error to stop script...\n++++++++++++++++++++++++++++++++++++++++'); end
        end

        function results = Inputs(values, defaults, title)
            % Inputs(values[, defaults, title])  Ask for one or more values
            %
            % values: a cell array with the text of each question
            % defaults: a cell array of strings, as long as values. Default empty
            % title: the title of the window
            % Returns a <n x 1 cell array> of strings. If the user cancels, raise an error.
            %
            % Example:
            %     answers = ez.Inputs({'x=', 'y='}, {'0','0'});
            %     x = ez.num(answers{1});
            %
            % See also ez.Confirm, ez.num

            if nargin<2, defaults = repmat({''},size(values)); end
            if nargin<3, title = 'Inputs:'; end
            results = inputdlg(values, title, 1, defaults, 'on');
            if isempty(results), stopcancelled(); end
        end

        function result = GetDir(title, path)
            % GetDir([title, path])  Ask for a folder
            %
            % title: the title showing on the dialogue
            % path: where to start, default the folder of the script that calls it
            % Returns the path as a string. If the user cancels, raise an error.
            %
            % Example:
            %     folder = ez.GetDir('Where is the data?', pwd);
            %
            % See also ez.GetFile, ez.SetFile

            if nargin<1, title = 'Select a folder...'; end
            if nargin<2, path = callerfolder(); end
            result = uigetdir(path,title);
            if isequal(result, 0), stopcancelled(); end
        end

        function [result, pathName] = GetFile(pattern, title, multiple)
            % [files, folder] = GetFile([pattern, title, multiple])  Ask for one or more files
            %
            % pattern: default all files. Eg, '*.*', {'*.m'}, {'*.xls';'*.txt';'*.csv'}, or with descriptions:
            %     {'*.m;*.fig;*.mat;*.slx;*.mdl','MATLAB Files (*.m,*.fig,*.mat,*.slx,*.mdl)';
            %      '*.mdl;*.slx','Models (*.slx, *.mdl)';
            %      '*.*','All Files (*.*)'}
            % title: the title showing on the dialogue
            % multiple: 1 (default) allows to select several files, 0 only one
            % Returns a nx1 cell with the full paths, also for one file, and their folder.
            % If the user cancels, raise an error.
            %
            % Example:
            %     files = ez.GetFile({'*.csv'}, 'Select the data');
            %     file = ez.GetFile('*.nii', 'Select one image', 0);
            %     file = file{1};
            %
            % See also ez.GetDir, ez.SetFile, ez.ls

            if nargin<1, pattern = {'*.*','All Files (*.*)'}; end
            if nargin<2, title = 'Select file(s)...'; end
            if nargin<3 || isequal(multiple,1), multiple = 'on'; elseif isequal(multiple,0), multiple = 'off'; end

            [fileName,pathName] = uigetfile(pattern, title, 'MultiSelect', multiple);
            if isequal(fileName, 0), stopcancelled(); end
            result = fullfile(pathName, reshape(cellstr(fileName),[],1));
        end

        function [result, pathName] = SetFile(defaultFileName, title)
            % [file, folder] = SetFile([defaultFileName, title])  Ask where to save a file
            %
            % defaultFileName: a file name with or without full path. Without, it starts in the folder of the script that calls it
            % title: the title showing on the dialogue
            % Returns the full path as a string, and its folder. It does not save anything.
            % If the user cancels, raise an error.
            %
            % Example:
            %     file = ez.SetFile('results.xlsx');
            %     ez.savex({'a',1}, file)
            %
            % See also ez.GetFile, ez.GetDir

            if nargin<1, defaultFileName = ''; end
            if nargin<2, title = 'Save (as) ...'; end
            if ~any(defaultFileName==filesep), defaultFileName = fullfile(callerfolder(), defaultFileName); end
            [fileName,pathName] = uiputfile({'*.*','All Files (*.*)'},title,defaultFileName);
            if isequal(fileName, 0), stopcancelled(); end
            result = fullfile(pathName, fileName);
        end
    end

    %% Tables, Excel and csv
    methods(Static)
        function varargout = readx(varargin)
            % readx(path[, option, value, ...])  Read an Excel or csv file into a table, as readtable
            %
            % Options are those of readtable, eg, 'Sheet', 'Range', 'ReadVariableNames'.
            % Characters that are not valid in the name of a variable (eg, .) are replaced with _ (warning suppressed).
            %
            % Example:
            %     T = ez.readx('data.xlsx');
            %     T = ez.readx('data.xlsx', 'Sheet','Sheet2', 'Range','A1:C10');
            %
            % See also ez.savex, ez.t2c, ez.csv2cell

            % Variable names were modified to make them valid MATLAB identifiers. The original names are saved in the VariableDescriptions property.
            S = [warning('off','MATLAB:table:ModifiedVarnames'); warning('off','MATLAB:table:ModifiedAndSavedVarnames')];
            restoring = onCleanup(@() warning(S));
            [varargout{1:nargout}] = readtable(varargin{:});
        end

        function savex(data,path)
            % savex(data, path)  Save a table or a cell array as an Excel or csv file
            %
            % data: a table, which is written with a header, or a cell array or matrix, which is written as it is
            % path: ends with .xlsx or .csv (or .xls on Windows). An existing file is always replaced
            %
            % Example:
            %     T = table([1;2], {'a';'b'}, 'VariableNames',{'id','name'});
            %     ez.savex(T, 'data.xlsx')
            %     ez.savex({'id','name'; 1,'a'}, 'data.csv')
            %
            % See also ez.writex, ez.readx, ez.cell2csv

            path = fullpathof(path);
            [~,~,ext] = fileparts(path);
            if isempty(ext), error('The file needs an extension, eg, .xlsx: %s', path); end
            if isnumeric(data) || islogical(data), data = num2cell(data); end
            % the old file is replaced only after all went well
            temp = [tempname ext];
            if iscell(data), writecell(data,temp); else writetable(data,temp); end
            transfer(@movefile, temp, path);
        end

        function varargout = writex(varargin)
            % writex(data, path)  The same as ez.savex
            %
            % Example:
            %     ez.writex({'id','name'; 1,'a'}, 'data.xlsx')
            %
            % See also ez.savex

            [varargout{1:nargout}] = ez.savex(varargin{:});
        end

        function res = header(VariableNames)
            % header({'name', ...})  An empty table with these columns
            %
            % Fill it with ez.append.
            %
            % Example:
            %     xlsx = ez.header({'col_cellstr','col_double','col_cellstr2'});
            %     xlsx = ez.append(xlsx, {'string',2,'[3,4]'});
            %
            % See also ez.append, ez.savex

            % https://www.mathworks.com/matlabcentral/answers/112462
            % https://www.mathworks.com/help/matlab/ref/table.html
            res = cell2table(cell(0,numel(VariableNames)),'VariableNames',VariableNames);
        end

        function res = append(res,rowcell)
            % append(T, {value, ...})  Add a row to a table
            %
            % T: an existing table, eg, from ez.header
            % value: one for each column. The first row decides the type: text makes a cellstr column, a number a double column
            % Returns the new table.
            %
            % Example:
            %     xlsx = ez.header({'col_cellstr','col_double','col_cellstr2'});
            %     xlsx = ez.append(xlsx, {'string',2,'[3,4]'});
            %
            % See also ez.header, ez.savex

            res = [res; rowcell];
        end

        function T = c2t(C)
            % c2t(C)  A cell array with a header row as a table
            %
            % C: the first row has the names of the columns, which are made valid if necessary
            %
            % Example:
            %     T = ez.c2t({'id','name'; 1,'a'; 2,'b'});
            %
            % See also ez.t2c, ez.header

            if ~iscell(C), T=C; return; end
            T = cell2table(C(2:end,:));
            T.Properties.VariableNames = matlab.lang.makeValidName(C(1,:));
        end

        function C = t2c(T)
            % t2c(T)  A table as a cell array with a header row
            %
            % Example:
            %     T = table([1;2], {'a';'b'}, 'VariableNames',{'id','name'});
            %     ez.t2c(T)    % {'id','name'; 1,'a'; 2,'b'}
            %
            % See also ez.c2t

            if ~istable(T), C=T; return; end
            C = table2cell(T);
            C = [T.Properties.VariableNames;C];
        end

        function cell2csv(csvFile,cellArray)
            % cell2csv(csvFile, cellArray)  Write a cell array to a csv file
            %
            % cellArray: works with empty cells, numeric, char, string, row vector, and logical cells. Others become NA
            %
            % Notes:
            %     1. A row vector such as [1 2 3] will be separated by two spaces, that is "1  2  3"
            %     2. Text with a comma or a quotation mark is put in quotation marks, as Excel does.
            %     3. For tables: ez.savex(T,'file.csv')
            %
            % Example:
            %     ez.cell2csv('data.csv', {'id','name'; 1,'a'; [1 2 3],''})
            %
            % See also ez.csv2cell, ez.savex

            fid = fopen(csvFile,'w','n','UTF-8');
            if fid<0, error('Cannot write %s', csvFile); end
            closing = onCleanup(@() fclose(fid));
            for i = 1:size(cellArray,1)
                fields = cellfun(@csvfield, cellArray(i,:), 'UniformOutput', false);
                fprintf(fid, '%s\n', joinarray(fields,','));
            end
        end

        function result = csv2cell(csvFile)
            % csv2cell(csvFile)  Read a csv file into a cell array
            %
            % It does not care about whether the csv has a header or not.
            %
            % Notes:
            %     1. Basically everything defaults to string. However there are 2 exceptions:
            %        if a field is like a num, or nums separated by spaces, it is converted to num.
            %        If a field is empty, it is converted to an empty array [].
            %     2. The [] is because I mainly process numbers. It is convenient to concatenate:
            %        [[113 128], []] returns [113 128] as expected, [[113 128], ''] returns text.
            %     3. For tables: ez.readx(csvFile)
            %
            % Example:
            %     ez.cell2csv('data.csv', {'id','name'; 1,'a'; [1 2 3],''})
            %     ez.csv2cell('data.csv')    % {'id','name'; 1,'a'; [1 2 3],[]}
            %
            % See also ez.cell2csv, ez.readx

            fid = fopen(csvFile,'r','n','UTF-8');
            if fid<0, error('Cannot read %s', csvFile); end
            text = fread(fid,[1 Inf],'*char');
            fclose(fid);
            if ~isempty(text) && double(text(1))==65279, text(1) = []; end  % the byte order mark of Excel
            result = cellfun(@csvvalue, splitcsv(text), 'UniformOutput', false);
        end

        function [raw,num,txt] = xls2cell_windows_w_excel(varargin)
            % [raw, num, txt] = xls2cell_windows_w_excel(path[, sheet, range])  Read a sheet of an Excel file, obsolete: use ez.readx
            %
            % sheet: a name or a positive integer, default the first
            % range: eg, 'B2:C3', 'B:B'. It can also be the second argument
            % raw: a cell with everything, num: a matrix of the numbers, txt: a cell of the text
            %
            % Example:
            %     raw = ez.xls2cell_windows_w_excel('data.xlsx', 'Sheet1', 'A1:C10');
            %
            % See also ez.readx, ez.t2c

            [num,txt,raw] = xlsread(varargin{:});
        end
    end

    %% Figures
    methods(Static)
        function export(path, varargin)
            % export([path, option, ..., fig])  Save a figure as pdf, eps, jpg, png, tif or bmp
            %
            % path: without extension it is a pdf. Default 'Fig_' and the time
            % fig: a figure, or its number. Default the current (last activated) one, also if there is no such figure
            %
            % Options:
            %     'append'         add a page to the file, for pdf and tif
            %     'bookmark'       also a bookmark, for pdf: the name of the figure, or else its title
            %     'nocrop'         the whole figure, not only its content. For all formats
            %     'transparent'    no background, for pdf, eps and png
            %     'm2.5'           size relative to the screen, for images. Default m1
            %     'r300'           or dots per inch, for images
            %     'q50'            quality, for jpg: 0...100 (highest quality, largest filesize), 101 lossless. Default q95
            %     'a1' to 'a4'     (anti-alias) is not needed any more, and ignored
            %
            % Notes:
            %     1. For publication, export as pdf (vector). For viewing, as jpg.
            %     2. Size: adjust the figure size manually, then export, eg, set(gcf, 'Position', [100 100 150 150]);
            %     3. Buttons and other controls are left out.
            %     4. It needs R2022a or newer, and no other program.
            %
            % Example:
            %     ez.export('Fig.pdf')
            %     ez.export('Fig.pdf', 'nocrop', 'bookmark')
            %     ez.export('Fig.pdf', 'append', 'bookmark')      % one more page
            %     ez.export('Fig.jpg', 'm2.5', 'q50')
            %     ez.export(sprintf('Fig%d.png',3), 'r300', 3)    % figure 3
            %
            % See also ez.ps2pdf, ez.winfind

            if nargin<1, path = ['Fig_' ez.moment() '.pdf']; end
            exportfigure(path, varargin);
        end

        function ps2pdf(src, dest, crop, append, gray, quality)
            % ps2pdf(src, dest[, crop, append, gray, quality])  Convert a ps or eps file to pdf
            %
            % src: the ps or eps file
            % dest: the pdf file, an existing one is replaced
            % crop: whether to crop the borders off an eps. Default: true
            % append: whether the pages should be appended to the end of the pdf (if the pdf exists already). Default: false
            % gray: whether the output pdf should be grayscale or not. Default: false
            % quality: the level of image bitmap quality to output. A larger value gives a higher quality.
            %          quality > 100 gives lossless output. Default: ghostscript prepress default
            %
            % It needs ghostscript. macOS: brew install ghostscript
            % Windows, Linux: https://ghostscript.com/releases/gsdnld.html
            %
            % Example:
            %     ez.ps2pdf('spm.ps', 'spm.pdf')
            %     ez.ps2pdf('more.ps', 'spm.pdf', true, true)    % add its pages
            %
            % See also ez.export

            if nargin<3, crop = true; end
            if nargin<4, append = false; end
            if nargin<5, gray = false; end
            if nargin<6, quality = []; end
            src = fullpathof(src); dest = fullpathof(dest);
            if ~ez.isfile(src), error('There is no file %s', src); end
            options = '-q -dNOPAUSE -dBATCH -sDEVICE=pdfwrite -dPDFSETTINGS=/prepress';
            if crop, options = [options ' -dEPSCrop']; end
            if gray, options = [options ' -sColorConversionStrategy=Gray -dProcessColorModel=/DeviceGray']; end
            if ~isempty(quality)
                options = [options ' -dAutoFilterColorImages=false -dAutoFilterGrayImages=false'];
                if quality>100
                    options = [options ' -dColorImageFilter=/FlateEncode -dGrayImageFilter=/FlateEncode'];
                else
                    v = 1 + (quality<80);
                    dict = sprintf('<< /QFactor %.2f /Blend 1 /HSample [%d 1 1 %d] /VSample [%d 1 1 %d] >>', 1-quality/100, v, v, v, v);
                    options = [options ' -dColorImageFilter=/DCTEncode -dGrayImageFilter=/DCTEncode -c "<< /ColorImageDict ' dict ' /GrayImageDict ' dict ' >> setdistillerparams"'];
                end
            end
            sources = ['"' src '"'];
            if append && ez.isfile(dest), sources = ['"' dest '" ' sources]; end
            % dest is replaced only after all went well
            temp = [tempname '.pdf'];
            [status,msg] = system(sprintf('%s -sOutputFile="%s" %s -f %s', ghostscript(), temp, options, sources));
            if status~=0 || ~ez.isfile(temp), error('ghostscript cannot convert %s: %s', src, msg); end
            transfer(@movefile, temp, dest);
        end

        function wintop(fig)
            % wintop([fig])  Keep a figure on top of the other windows, or stop doing so
            %
            % fig: default the current figure. It must be visible and not docked
            % Call it again to stop. This is different from .WindowStyle='modal' where mouse cannot click elsewhere.
            %
            % Example:
            %     fig = figure;
            %     ez.wintop(fig)
            %
            % See also ez.winmove

            if nargin<1, fig = gcf; end
            if ~hasjavadesktop()
                if strcmp(get(fig,'WindowStyle'),'alwaysontop'), style = 'normal'; else style = 'alwaysontop'; end
                set(fig,'WindowStyle',style);
                return;
            end
            % until R2024b, only the window itself has this setting, https://undocumentedmatlab.com
            if ~strcmp(get(fig,'Visible'),'on') || ~strcmp(get(fig,'WindowStyle'),'normal'), error('The figure must be visible and not docked'); end
            drawnow;
            S = warning('off','all');
            restoring = onCleanup(@() warning(S));
            frame = get(handle(fig),'JavaFrame');
            window = frame.fHG2Client.getWindow;
            if isempty(window), error('The figure has no window'); end
            window.setAlwaysOnTop(~window.isAlwaysOnTop);
        end

        function h=winfind(regexname)
            % winfind(regexname)  The figures with this name
            %
            % regexname: figure name in regex (case sensitive)
            % Returns a Figure array (empty if not found), index using h(1).
            %
            % Example:
            %     figure('Name','Result 1');
            %     h = ez.winfind('^Result');
            %
            % See also ez.winclose, ez.winmove

            % 0=root object (screen)
            h = findall(0,'type','figure','-regexp','name',regexname);
        end

        function winclose(regexname)
            % winclose([regexname])  Close the figures with this name, or all
            %
            % regexname: figure name in regex (case sensitive). If not provided, close all force
            % If not found, nothing happens.
            %
            % Example:
            %     ez.winclose('^Result')
            %     ez.winclose()
            %
            % See also ez.winfind, ez.clear

            if ~exist('regexname','var'),
                close all force;
            else
                % 0=root object (screen)
                h = findall(0,'type','figure','-regexp','name',regexname);
                close(h);  % h empty is fine
            end
        end

        function varargout = winmove(varargin)
            % winmove([fig, ]position)  Move a figure on the screen
            %
            % A wrapper of movegui(): it preserves the figure's size.
            % fig: default the current figure
            % position: [left, top] or 'north', 'south', 'east', 'west', 'northeast', 'northwest', 'southeast', 'southwest', 'center', 'onscreen'
            %
            % Notes:
            %     1. How to get screen size: get(0,'units'); get(0,'screensize')
            %     2. On Windows systems, a pixel is 1/96th of an inch, 96DPI; Mac, 72DPI; Linux, determined by system resolution.
            %
            % Example:
            %     ez.winmove('center')
            %     ez.winmove(gcf, 'northeast')
            %
            % See also ez.wintop, ez.winfind

            [varargout{1:nargout}] = movegui(varargin{:});
        end

        function varargout = findj(varargin)
            % findj([control, option, ...])  Find the Java object behind a control, until R2024b
            %
            % control: a button, list etc. of a figure. Without arguments, a window shows all controls of the figure
            % option: see help findjobj, after the first use
            % By Yair Altman, https://www.mathworks.com/matlabcentral/fileexchange/14317
            %
            % Notes:
            %     1. It needs internet the first time: it is downloaded to the preferences folder of matlab,
            %        unless findjobj is in the search path.
            %     2. R2025a and newer have no Java controls. There it stops with an error that tells what to use instead.
            %
            % Example:
            %     button = uicontrol('String','OK');
            %     jbutton = ez.findj(button);
            %     jbutton.setToolTipText('Click here')
            %     findj(button)         % after the first time, the name alone is enough
            %
            % See also ez.wintop, ez.shortcut

            if ~hasjavadesktop()
                error('ez:findj:noJava',['Controls are not Java objects any more since R2025a, so there is nothing to find. Instead:\n' ...
                    '    a tooltip                    control.Tooltip = ''text''\n' ...
                    '    colors in a table or list    uistyle, addStyle\n' ...
                    '    your own html                uihtml\n' ...
                    '    look at a control            findall(gcf,''Type'',''uicontrol''), inspect(object), methodsview(object)\n' ...
                    'More: https://www.mathworks.com/products/matlab/app-designer/java-swing-alternatives.html']);
            end
            if isempty(which('findjobj')), addpath(findjobjfolder()); end
            [varargout{1:nargout}] = findjobj(varargin{:});
            try, ez.shortcut(); catch, end
        end
    end
end

%% Shared by several functions
function result = hasjavadesktop()
% until R2024b, matlab drew its windows with Java
    result = exist('OCTAVE_VERSION','builtin')==0 && verLessThan('matlab','25.1');
end

function folder = shortcutfolder(folder)
    if isempty(folder), error('userpath is empty, so give a folder as the second argument'); end
    folder = fullpathof(folder);
    if ~isfolderpath(folder), error('There is no folder %s', folder); end
end

function folder = callerfolder()
% the folder of the script that calls the ez function which calls this, or the current folder
    stack = dbstack('-completenames');
    if numel(stack)<3 || isempty(stack(3).file), folder = pwd; else folder = fileparts(stack(3).file); end
end

function stopcancelled()
    error('MATLAB:UNIQUE:NotEnoughInputs','++++++++++++++++++++++++++++++++++++++++\nUser canceled. Raise error to stop script...\n++++++++++++++++++++++++++++++++++++++++');
end

function parts = samerows(args)
% strings and n*1 cell arrays as one cell array, a row for each result: a string is repeated in all rows
    sizes = cellfun(@size, args(cellfun(@iscell,args)), 'UniformOutput', false);
    if any(cellfun(@(e) e(2)~=1, sizes)), error('Input only supports n*1 cell array'); end
    for i = 1:numel(args)
        if ~iscell(args{i}), args{i} = repmat({args{i}},sizes{1}); end
    end
    parts = [args{:}];
end

function text = joinarray(input, sep)
% one string from a string, a cell array, or numbers. sep can have \t and \n
    if ischar(input), input = cellstr(input); end
    if ~iscell(input), input = num2cell(input); end
    sep = sprintf(strrep(sep,'%','%%'));
    text = '';
    for i = 1:numel(input)
        item = input{i};
        if isnumeric(item) || islogical(item) || iscell(item)
            if numel(item)==1 && ~iscell(item), item = sprintf('%.15g',item); else item = joinarray(item,sep); end
        elseif ~ischar(item)
            item = char(item);
        end
        if i>1, text = [text sep]; end
        text = [text item];
    end
end

function [array, found] = finditem(array, item)
% the array as a nx1 cell, and which of it is the item. item: a value, or a function that tells
    if ~iscell(array), array = num2cell(array); end
    array = array(:);
    if isa(item,'function_handle')
        test = @(x) any(item(x)) && all(item(x));
    elseif ischar(item)
        test = @(x) strcmp(x,item);
    else
        test = @(x) ~ischar(x) && isequal(x,item);
    end
    found = false(size(array));
    for i = 1:numel(array), found(i) = test(array{i}); end
end

function args = legacize(args)
% ez.unique, union etc. give the order and shape of results as before R2012b
    if ~any(strcmp('legacy',args)), args{end+1} = 'legacy'; end
end

%% ez.cell2csv, csv2cell
function text = csvfield(x)
    if isempty(x)
        text = '';
    elseif islogical(x) && numel(x)==1
        if x, text = 'TRUE'; else text = 'FALSE'; end
    elseif isnumeric(x) && size(x,1)==1
        text = joinarray(x,'  ');
    elseif (ischar(x) && size(x,1)==1) || isa(x,'string')
        text = char(x);
    else
        text = 'NA';
    end
    if any(text==',' | text=='"' | text==10 | text==13), text = ['"' strrep(text,'"','""') '"']; end
end

function data = splitcsv(text)
% all fields as text. Commas and line breaks inside quotation marks belong to the field
    text = strrep(strrep(text,char([13 10]),char(10)),char(13),char(10));
    data = {};
    if isempty(text), return; end
    if text(end)~=10, text(end+1) = char(10); end
    quoted = mod(cumsum(text=='"'),2)==1;
    ends = find((text==',' | text==10) & ~quoted);
    if isempty(ends) || ends(end)~=numel(text), error('A quotation mark is not closed'); end
    row = 1; column = 1; start = 1;
    for i = ends
        field = text(start:i-1);
        if numel(field)>1 && field(1)=='"' && field(end)=='"', field = strrep(field(2:end-1),'""','"'); end
        data{row,column} = field;
        if text(i)==10, row = row+1; column = 1; else column = column+1; end
        start = i+1;
    end
end

function x = csvvalue(x)
    if ~ischar(x) || isempty(strtrim(x)), x = []; return; end
    number = '[-+]?(\d+\.?\d*|\.\d+)([eE][-+]?\d+)?';
    if ~isempty(regexp(x,['^\s*' number '(\s+' number ')*\s*$'],'once'))
        x = sscanf(x,'%f')';
    elseif any(strcmpi(strtrim(x),{'nan','inf','-inf'}))
        x = str2double(x);
    end
end

%% ez.export
function exportfigure(path, options)
    path = fullpathof(path);
    if isempty(regexpi(path,'\.(pdf|eps|jpg|jpeg|png|tif|tiff|bmp)$','once')), path = [path '.pdf']; end
    [folder,~,format] = fileparts(path);
    format = lower(format(2:end));
    if ~isfolderpath(folder), error('There is no folder %s', folder); end

    fig = get(0,'CurrentFigure');
    append = false; bookmark = false; nocrop = false; transparent = false;
    dpi = get(0,'ScreenPixelsPerInch'); quality = 95;
    for i = 1:numel(options)
        option = options{i};
        if isa(option,'string'), option = char(option); end
        if ~ischar(option)
            if numel(option)==1 && ishghandle(option) && strcmp(get(option,'Type'),'figure'), fig = option; end
            continue;
        end
        option = regexprep(lower(option),'^-','');
        switch option
            case 'append', append = true;
            case 'bookmark', bookmark = true;
            case 'nocrop', nocrop = true;
            case 'transparent', transparent = true;
            otherwise
                value = str2double(option(2:end));
                if isempty(option) || isnan(value) || ~any(option(1)=='mrqa')
                    error('There is no option %s. ez.export has: append, bookmark, nocrop, transparent, m1, r300, q95', option);
                end
                if option(1)=='m', dpi = value*get(0,'ScreenPixelsPerInch'); end
                if option(1)=='r', dpi = value; end
                if option(1)=='q', quality = value; end
        end
    end
    if isempty(fig), error('There is no figure to export'); end
    fig = handle(fig);
    if append && ~any(strcmp(format,{'pdf','tif','tiff'})), error('append is only for pdf and tif'); end
    if bookmark && ~strcmp(format,'pdf'), error('bookmark is only for pdf'); end
    if transparent && ~any(strcmp(format,{'pdf','eps','png'})), error('transparent is only for pdf, eps and png'); end
    drawnow;

    % it tells of each button that it is left out
    % the name of this warning changed in R2025a, where print also tells that InvertHardcopy is not needed any more
    S = [warning('off','MATLAB:print:ExportExcludesUI')
         warning('off','MATLAB:print:ExportappForUIFigureWithUIControl')
         warning('off','MATLAB:print:InvertHardcopyIgnoredDefaultColorUsed')];
    restoring = onCleanup(@() warning(S));
    if any(strcmp(format,{'pdf','eps'}))
        exportvector(fig, path, format, append, bookmark, nocrop, transparent);
    else
        exportimage(fig, path, format, append, nocrop, transparent, dpi, quality);
    end
end

function exportvector(fig, path, format, append, bookmark, nocrop, transparent)
    color = 'current';
    if transparent, color = 'none'; end
    if nocrop
        % a frame around everything, in the color of the figure
        frame = annotation(fig,'rectangle',[0 0 1 1],'Color',fig.Color);
        removing = onCleanup(@() delete(frame));
    end
    options = {'ContentType','vector','BackgroundColor',color};
    marks = cell(0,2);
    if append
        % appending can lose the bookmarks, so they are written again
        if isthere(path), marks = pdfbookmarks(path); end
        options = [options {'Append',true}];
    end
    exportgraphics(fig, path, options{:});
    if ~strcmp(format,'pdf') || (~bookmark && isempty(marks)), return; end
    try
        if bookmark, marks(end+1,:) = {figuretitle(fig), Inf}; end
        setpdfbookmarks(path, marks);
    catch problem
        warning('ez:export:bookmark','%s is saved, but without its bookmarks: %s', path, problem.message);
    end
end

function text = figuretitle(fig)
% the name of the figure, or the title of its first axes, or its number
    text = fig.Name;
    if isempty(text)
        for ax = reshape(findobj(fig,'Type','axes'),1,[])
            title = get(get(ax,'Title'),'String');
            if ~isempty(title), text = joinarray(title,' '); end
        end
    end
    if isempty(text), text = sprintf('Figure %d', fig.Number); end
end

function exportimage(fig, path, format, append, nocrop, transparent, dpi, quality)
    if transparent
        % what is see-through is brighter on white than on black
        white = double(figureimage(fig, nocrop, dpi, 'white'));
        black = double(figureimage(fig, nocrop, dpi, 'black'));
        alpha = min(max(1-max(white-black,[],3)/255,0),1);
        image = uint8(black./repmat(max(alpha,1/255),[1 1 3]));
        imwrite(image, path, 'Alpha', alpha);
        return;
    end
    image = figureimage(fig, nocrop, dpi, 'current');
    switch format
        case {'jpg','jpeg'}
            if quality>100, options = {'Mode','lossless'}; else options = {'Quality',quality}; end
        case {'tif','tiff'}
            options = {'Resolution',dpi};
            if append && isthere(path), options = [options {'WriteMode','append'}]; end
        case 'png'
            options = {'ResolutionUnit','meter','XResolution',dpi/0.0254,'YResolution',dpi/0.0254};
        otherwise
            options = {};
    end
    imwrite(image, path, options{:});
end

function image = figureimage(fig, nocrop, dpi, color)
    temp = [tempname '.png'];
    removing = onCleanup(@() ez.rm(temp));
    if ~nocrop
        exportgraphics(fig, temp, 'Resolution', dpi, 'BackgroundColor', color);
    else
        old = get(fig, {'Color','InvertHardcopy','PaperPositionMode'});
        restoring = onCleanup(@() set(fig, {'Color','InvertHardcopy','PaperPositionMode'}, old));
        if ~strcmp(color,'current'), fig.Color = color; end
        set(fig,'InvertHardcopy','off','PaperPositionMode','auto');
        print(fig, temp, '-dpng', '-noui', sprintf('-r%d',round(dpi)));
    end
    image = imread(temp);
    if size(image,3)==1, image = repmat(image,[1 1 3]); end
end

%% ez.export: bookmarks of a pdf file
% The files of exportgraphics are simple: readable objects and a plain index at the end.
% A pdf may be changed by adding objects and another index after its end, and that is all that happens here.
function marks = pdfbookmarks(path)
% the bookmarks as a nx2 cell: title, page
    marks = cell(0,2);
    try
        text = pdftext(path);
        root = pdfobject(text, pdfref(text,'/Root'));
        outlines = pdfref(root,'/Outlines');
        if isempty(outlines), return; end
        pages = pdfpages(text, pdfref(root,'/Pages'));
        id = pdfref(pdfobject(text,outlines),'/First');
        while ~isempty(id)
            item = pdfobject(text,id);
            title = regexp(item,'/Title\s*<([0-9A-Fa-f\s]+)>','tokens','once');
            page = find(pages==pdfref(item,'/Dest\s*\['));
            if ~isempty(title) && ~isempty(page)
                codes = hex2dec(reshape(regexprep(title{1},'\s',''),4,[])')';
                marks(end+1,:) = {char(codes(codes~=65279)), page};
            end
            id = pdfref(item,'/Next');
        end
    catch
        % not a file of ez.export
    end
end

function setpdfbookmarks(path, marks)
% marks: a nx2 cell: title, page. Inf is the last page
    text = pdftext(path);
    if isempty(regexp(text,'startxref\s+\d+\s+%%EOF\s*$','once')), error('unknown kind of pdf file'); end
    rootid = pdfref(text,'/Root');
    root = strtrim(pdfobject(text,rootid));
    pages = pdfpages(text, pdfref(root,'/Pages'));
    count = regexp(text,'/Size\s+(\d+)','tokens');
    first = str2double(count{end}{1});
    previous = regexp(text,'startxref\s+(\d+)','tokens');
    n = size(marks,1);

    root = regexprep(root,'/Outlines\s*\d+\s+\d+\s+R','');
    objects = {rootid, regexprep(root,'>>$',sprintf('/Outlines %d 0 R>>',first))
               first, sprintf('<</Type/Outlines/Count %d/First %d 0 R/Last %d 0 R>>',n,first+1,first+n)};
    for i = 1:n
        item = sprintf('<</Title<FEFF%s>/Parent %d 0 R/Dest[%d 0 R/Fit]', sprintf('%04X',double(marks{i,1})), first, pages(min(marks{i,2},end)));
        if i>1, item = [item sprintf('/Prev %d 0 R',first+i-1)]; end
        if i<n, item = [item sprintf('/Next %d 0 R',first+i+1)]; end
        objects(end+1,:) = {first+i, [item '>>']};
    end

    added = char(10);
    index = sprintf('xref\n');
    for i = 1:size(objects,1)
        index = [index sprintf('%d 1\n%010d 00000 n \n', objects{i,1}, numel(text)+numel(added))];
        added = [added sprintf('%d 0 obj\n',objects{i,1}) objects{i,2} sprintf('\nendobj\n')];
    end
    added = [added index sprintf('trailer\n<</Size %d/Root %d 0 R/Prev %s>>\nstartxref\n%d\n%%%%EOF\n', first+n+1, rootid, previous{end}{1}, numel(text)+numel(added))];
    fid = fopen(path,'a');
    if fid<0, error('cannot write to it'); end
    fwrite(fid, uint8(added));
    fclose(fid);
end

function text = pdftext(path)
    fid = fopen(path,'r');
    if fid<0, error('cannot read it'); end
    text = char(fread(fid,[1 Inf],'*uint8'));
    fclose(fid);
end

function body = pdfobject(text, id)
% the newest version of an object
    body = regexp(text,sprintf('(?<=[\\r\\n])%d 0 obj\\s*(.*?)endobj',id),'tokens');
    if isempty(body), error('its object %d is missing or compressed', id); end
    body = body{end}{1};
end

function id = pdfref(text, key)
    id = regexp(text,[key '\s*(\d+)\s+\d+\s+R'],'tokens');
    if isempty(id), id = []; else id = str2double(id{end}{1}); end
end

function pages = pdfpages(text, id)
% the numbers of the page objects, in order. Pages can be in groups
    body = pdfobject(text,id);
    kids = regexp(body,'/Kids\s*\[(.*?)\]','tokens','once');
    if isempty(kids), pages = id; return; end
    kids = regexp(kids{1},'(\d+)\s+\d+\s+R','tokens');
    pages = [];
    for i = 1:numel(kids), pages = [pages pdfpages(text, str2double(kids{i}{1}))]; end
end

%% ez.ps2pdf
function command = ghostscript()
% the command that starts ghostscript
    if ispc
        found = {};
        for root = {getenv('ProgramFiles'), getenv('ProgramFiles(x86)')}
            if ~isempty(root{1}), found = [existing(fullfile(root{1},'gs','gs*','bin','gswin*c.exe'),false) found]; end
        end
        if ~isempty(found), command = ['"' found{end} '"']; return; end
        names = {'gswin64c','gswin32c','gs'};
        ask = 'where %s';
    else
        names = {'gs','/opt/homebrew/bin/gs','/usr/local/bin/gs','/usr/bin/gs'};
        ask = 'command -v %s';
    end
    for i = 1:numel(names)
        [status,~] = system(sprintf(ask,names{i}));
        if status==0
            command = names{i};
            % the libraries of matlab do not fit other programs
            if ~ispc, command = ['LD_LIBRARY_PATH= DYLD_LIBRARY_PATH= ' command]; end
            return;
        end
    end
    error('ez:ps2pdf:noGhostscript','ez.ps2pdf needs ghostscript. macOS: brew install ghostscript. Windows, Linux: https://ghostscript.com/releases/gsdnld.html');
end

%% ez.findj
function folder = findjobjfolder()
% where findjobj.m is: beside ez.m in a clone of the repository, or else downloaded once
    folder = fullfile(fileparts(mfilename('fullpath')),'vendor','findjobj');
    if isthere(fullfile(folder,'findjobj.m')), return; end
    folder = fullfile(prefdir,'ez','findjobj');
    if isthere(fullfile(folder,'findjobj.m')), return; end
    if ~isfolderpath(folder), mkdir(folder); end
    url = 'https://raw.githubusercontent.com/superkeyor/ez/master/vendor/findjobj/findjobj.m';
    temp = [tempname '.m'];
    try
        websave(temp,url);
    catch problem
        error('Cannot download findjobj (%s). Put findjobj.m from https://www.mathworks.com/matlabcentral/fileexchange/14317 in %s', problem.message, folder);
    end
    transfer(@movefile, temp, fullfile(folder,'findjobj.m'));
end

%% ez.ls, fls, lsd, cp, mv, rn, rm, mkdir, lns, exists, cf
function path = fullpathof(path)
% full path without a trailing / or \. A link stays a link.
    path = GetFullPath(char(path), 'lean');
    if ispc && ~isempty(regexp(path,'^[A-Za-z]:[/\\]?$','once')), return; end
    path = regexprep(path,'(?<=.)[/\\]+$','');
end

function result = isfolderpath(path)
% full path, because exist() also looks in the search path of matlab
    result = exist(fullpathof(path),'dir')==7;
end

function result = isthere(path)
    result = exist(path,'file')~=0 || exist(path,'dir')==7;
end

function name = nameof(path)
    [~,name,ext] = fileparts(path);
    name = [name ext];
end

function result = haswildcard(path)
% brackets are no wildcard: 'a[1].txt' must never mean a1.txt
    result = any(path=='*' | path=='?');
end

function items = existing(path, required)
% the existing files and folders for paths and wildcards, as full paths, in order and only once.
% An exact name comes before a wildcard. An empty name, and a wildcard without a match, give nothing.
% Any other missing name is an error if required.
    paths = cellstr(path);
    items = {};
    for i = 1:numel(paths)
        if isempty(paths{i}), continue; end
        full = fullpathof(paths{i});
        if isthere(full)
            found = {full};
        elseif haswildcard(full)
            found = matches(full);
        elseif required
            error('There is no file or folder %s', full);
        else
            found = {};
        end
        for j = 1:numel(found)
            if ~any(strcmp(items,found{j})), items{end+1} = found{j}; end
        end
    end
end

function found = matches(path)
% the files and folders that fit a full path with wildcards, also in the names of its folders
    found = {};
    parent = fileparts(path);
    if strcmp(parent,path), return; end
    if haswildcard(parent), parents = matches(parent); else parents = {parent}; end
    pattern = nameof(path);
    expr = wildcardexpr(pattern);
    for i = 1:numel(parents)
        if ~isfolderpath(parents{i}), continue; end
        listing = dir(parents{i});
        names = sort({listing.name});
        for j = 1:numel(names)
            % as in the shell, * does not match hidden files
            if any(strcmp(names{j},{'.','..'})) || (names{j}(1)=='.' && pattern(1)~='.'), continue; end
            if ~isempty(regexp(names{j},expr,'once')), found{end+1} = fullfile(parents{i},names{j}); end
        end
    end
end

function expr = wildcardexpr(pattern)
% a wildcard as a regular expression: * ? [abc] [!abc]
    expr = regexprep(pattern,'([\\.+^$(){}|])','\\$1');
    if isempty(regexp(expr,'\[.+\]','once')), expr = regexprep(expr,'([\[\]])','\\$1'); else expr = strrep(expr,'[!','[^'); end
    expr = ['^' strrep(strrep(expr,'*','.*'),'?','.') '$'];
end

function result = listing(args, wantfolders, deep, full)
% shared by ez.ls, fls and lsd
    names = {'folder','regex','full','hidden'};
    where = {'*','.'};
    n = 0;
    % the first arguments are the pattern and the folder, the rest are pairs of a name and its value
    while ~isempty(args) && n<2 && ~(mod(numel(args),2)==0 && ischar(args{1}) && any(strcmp(args{1},names)))
        n = n+1;
        where{n} = char(args{1});
        if isempty(where{n}), error('The pattern or the folder is empty'); end
        args(1) = [];
    end
    if mod(numel(args),2)~=0 || (~isempty(args) && ~iscellstr(args(1:2:end)))
        error('After the pattern and the folder write names and values, eg, ez.ls(folder,''regex'',''nii$'',''full'',false)');
    end
    expr = ''; hidden = false;
    for i = 1:2:numel(args)
        switch args{i}
            case 'folder'
                if n==2, error('The folder is given twice'); end
                where{2} = char(args{i+1});
                if isempty(where{2}), error('The pattern or the folder is empty'); end
            case 'regex', expr = args{i+1};
            case 'full', full = args{i+1};
            case 'hidden', hidden = args{i+1};
            otherwise, error('There is no option %s. ez.ls has: folder, regex, full, hidden', args{i});
        end
    end

    start = fullpathof(where{2});
    if ~isfolderpath(start), error('The second argument or ''folder'' is a folder, and there is no folder %s. For a regular expression write ez.ls(folder,''regex'',expr)', start); end
    pattern = where{1};
    if isempty(regexp(pattern,'^([/\\~]|[A-Za-z]:)','once')), pattern = [start filesep pattern]; end
    if isfolderpath(pattern)
        start = fullpathof(pattern);
        pattern = '*';
    else
        [start,name,ext] = fileparts(pattern);
        pattern = [name ext];
        start = fullpathof(start);
        % a script may ask for a folder that is not there yet
        if ~isfolderpath(start), result = cell(0,1); return; end
    end
    hidden = hidden || pattern(1)=='.';
    result = walkfolder(start, wantfolders, deep, hidden);
    short = regexprep(result,'^.*[/\\]','');
    if isthere([start filesep pattern]), keep = strcmp(short,pattern); else keep = ~cellfun(@isempty, regexp(short,wildcardexpr(pattern),'once')); end
    if ~isempty(expr), keep = keep & ~cellfun(@isempty, regexp(short,expr,'once')); end
    result = sort(result(keep));
    if ~full, result = regexprep(result,'^.*[/\\]',''); end
    result = reshape(result,[],1);
end

function found = walkfolder(folder, wantfolders, deep, hidden)
    found = cell(0,1);
    items = dir(folder);
    for i = 1:numel(items)
        name = items(i).name;
        if any(strcmp(name,{'.','..'})) || (~hidden && name(1)=='.'), continue; end
        path = fullfile(folder,name);
        if items(i).isdir==wantfolders, found{end+1,1} = path; end
        if deep && items(i).isdir, found = [found; walkfolder(path, wantfolders, deep, hidden)]; end
    end
end

function pairs = plancopy(src, dest, copying)
% every {src, dest} of ez.cp and ez.mv, after all checks, so that an error changes nothing
    dest = cellstr(dest);
    pairs = cell(0,2);
    if numel(dest)>1
        src = cellstr(src);
        if numel(src)==1, src = repmat(src,1,numel(dest)); end
        if numel(src)~=numel(dest), error('src and dest must have the same length'); end
        for i = 1:numel(dest), pairs = [pairs; plancopy(src{i}, dest{i}, copying)]; end
        checktargets(pairs);
        return;
    end
    items = existing(src, true);
    if isempty(items) || isempty(dest) || isempty(dest{1}), return; end
    dest = dest{1};
    full = fullpathof(dest);
    % '*' also matches the destination itself
    named = cellfun(@fullpathof, cellstr(src), 'UniformOutput', false);
    if numel(items)>1, items = items(~strcmp(items,full) | ismember(items,named)); end
    several = numel(items)>1;
    slash = any(dest(end)=='/\');
    folders = cellfun(@isfolderpath, items);
    [~,~,ext] = fileparts(full);

    % whether the destination means a folder. The first rule that fits counts:
    % 1. It exists as a folder or a file. 2. It ends with a slash.
    % 3. It is new: a folder for several sources or a folder, and for a name without extension
    whole = false;
    if isfolderpath(full)
        into = true;
    elseif isthere(full)
        if slash || several || folders(1), error('This must be a folder, but it is a file: %s', full); end
        into = false;
    elseif slash
        into = true;
    elseif several
        if ~isempty(ext) && ~all(folders), error('%d sources need a folder, not one file name: %s. End it with / if it is a folder.', numel(items), full); end
        into = true;
    else
        whole = folders(1);     % a becomes b, or b a copy of a
        into = ~whole && isempty(ext);
    end

    for i = 1:numel(items)
        if into, target = fullfile(full, nameof(items{i})); else target = full; end
        if strcmp(items{i},target), error('This is the same file: %s', target); end
        if folders(i) && strncmp([target filesep],[items{i} filesep],length(items{i})+1), error('A folder cannot go into itself: %s', items{i}); end
        if isfolderpath(target) || (isthere(target) && (folders(i) || (into && ~copying))), error('This exists already: %s', target); end
        pairs = [pairs; {items{i}, target}];
    end
    checktargets(pairs);
end

function checktargets(pairs)
    if numel(unique(pairs(:,2)))<size(pairs,1), error('Several sources would become the same file: %s', sprintf('%s ', pairs{:,1})); end
end

function transfer(fun, src, dest)
% copies or moves one file or folder to its new path. fun: @copyfile or @movefile
    folder = fileparts(dest);
    if ~isfolderpath(folder)
        [ok,msg] = mkdir(folder);
        if ~ok, error('Cannot create %s: %s', folder, msg); end
    end
    [ok,msg] = fun(src, dest, 'f');
    if ~ok, error('Cannot copy or move %s to %s: %s', src, dest, msg); end
end

function text = shellquote(text)
    text = ['''' strrep(text,'''','''\''''') ''''];
end

function folder = xplorerfolder()
% the folder in the active pane of xplorer2, or ''. Reads its address bar, without keys or the clipboard
    script = [tempname '.ps1'];
    answer = [tempname '.txt'];
    lines = xplorerscript();
    fid = fopen(script,'w');
    fprintf(fid,'%s\r\n',lines{:});
    fclose(fid);
    system(['powershell -NoProfile -ExecutionPolicy Bypass -File "' script '" "' answer '"']);
    folder = '';
    if exist(answer,'file')
        fid = fopen(answer,'r');
        folder = native2unicode(fread(fid,[1 Inf],'*uint8'),'UTF-8');
        fclose(fid);
        delete(answer);
    end
    delete(script);
end

function lines = xplorerscript()
    lines = {
        'param($answer)'
        '$ErrorActionPreference = ''Stop'''
        '$code = ''[DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr FindWindowEx(IntPtr parent, IntPtr after, string kind, string title);'
        '[DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr SendMessage(IntPtr window, uint message, IntPtr size, System.Text.StringBuilder text);'''
        '$api = Add-Type -PassThru -Namespace Ez -Name Api -MemberDefinition $code'
        'function Find-Folder($parent) {'
        '    $child = [IntPtr]::Zero'
        '    while (($child = $api::FindWindowEx($parent, $child, [NullString]::Value, [NullString]::Value)) -ne [IntPtr]::Zero) {'
        '        $text = New-Object Text.StringBuilder 32768'
        '        [void]$api::SendMessage($child, 13, [IntPtr]32768, $text)'
        '        if ([IO.Path]::IsPathRooted($text) -and [IO.Directory]::Exists($text)) { return [string]$text }'
        '        $found = Find-Folder $child'
        '        if ($found) { return $found }'
        '    }'
        '}'
        '$window = Get-Process xplorer2* | Where-Object MainWindowHandle -ne 0 | Select-Object -First 1'
        'if ($window) { [IO.File]::WriteAllText($answer, [string](Find-Folder $window.MainWindowHandle)) }'
        };
end

%% Functions of other authors
%% ez.fullpath
function File = GetFullPath(File, Style)
% GetFullPath - Get absolute canonical path of a file or folder
% Absolute path names are safer than relative paths, when e.g. a GUI or TIMER
% callback changes the current directory. Only canonical paths without "." and
% ".." can be recognized uniquely.
% Long path names (>259 characters) require a magic initial key "\\?\" to be
% handled by Windows API functions, e.g. for Matlab's FOPEN, DIR and EXIST.
%
% FullName = GetFullPath(Name, Style)
% INPUT:
%   Name:  String or cell string, absolute or relative name of a file or
%          folder. The path need not exist. Unicode strings, UNC paths and long
%          names are supported.
%   Style: Style of the output as string, optional, default: 'auto'.
%          'auto': Add '\\?\' or '\\?\UNC\' for long names on demand.
%          'lean': Magic string is not added.
%          'fat':  Magic string is added for short names also.
%          The Style is ignored when not running under Windows.
%
% OUTPUT:
%   FullName: Absolute canonical path name as string or cell string.
%          For empty strings the current directory is replied.
%          '\\?\' or '\\?\UNC' is added on demand.
%
% NOTE: The M- and the MEX-version create the same results, the faster MEX
%   function works under Windows only.
%   Some functions of the Windows-API still do not support long file names.
%   E.g. the Recycler and the Windows Explorer fail even with the magic '\\?\'
%   prefix. Some functions of Matlab accept 260 characters (value of MAX_PATH),
%   some at 259 already. Don't blame me.
%   The 'fat' style is useful e.g. when Matlab's DIR command is called for a
%   folder with les than 260 characters, but together with the file name this
%   limit is exceeded. Then "dir(GetFullPath([folder, '\*.*], 'fat'))" helps.
%
% EXAMPLES:
%   cd(tempdir);                    % Assumed as 'C:\Temp' here
%   GetFullPath('File.Ext')         % 'C:\Temp\File.Ext'
%   GetFullPath('..\File.Ext')      % 'C:\File.Ext'
%   GetFullPath('..\..\File.Ext')   % 'C:\File.Ext'
%   GetFullPath('.\File.Ext')       % 'C:\Temp\File.Ext'
%   GetFullPath('*.txt')            % 'C:\Temp\*.txt'
%   GetFullPath('..')               % 'C:\'
%   GetFullPath('..\..\..')         % 'C:\'
%   GetFullPath('Folder\')          % 'C:\Temp\Folder\'
%   GetFullPath('D:\A\..\B')        % 'D:\B'
%   GetFullPath('\\Server\Folder\Sub\..\File.ext')
%                                   % '\\Server\Folder\File.ext'
%   GetFullPath({'..', 'new'})      % {'C:\', 'C:\Temp\new'}
%   GetFullPath('.', 'fat')         % '\\?\C:\Temp\File.Ext'
%
% COMPILE:
%   Automatic: InstallMex GetFullPath.c uTest_GetFullPath
%   Manual:    mex -O GetFullPath.c
%   Download:  http://www.n-simon.de/mex
% Run the unit-test uTest_GetFullPath after compiling.
%
% Tested: Matlab 6.5, 7.7, 7.8, 7.13, WinXP/32, Win7/64
%         Compiler: LCC2.4/3.8, BCC5.5, OWC1.8, MSVC2008/2010
% Assumed Compatibility: higher Matlab versions
% Author: Jan Simon, Heidelberg, (C) 2009-2016 matlab.2010(a)n(MINUS)simon.de
%
% See also: CD, FULLFILE, FILEPARTS.

% $JRev: R-G V:032 Sum:zBDFj0/m8a0f Date:15-Jan-2013 01:06:12 $
% $License: BSD (use/copy/change/redistribute on own risk, mention the author) $
% $UnitTest: uTest_GetFullPath $
% $File: Tools\GLFile\GetFullPath.m $
% History:
% 001: 20-Apr-2010 22:28, Successor of Rel2AbsPath.
% 010: 27-Jul-2008 21:59, Consider leading separator in M-version also.
% 011: 24-Jan-2011 12:11, Cell strings, '~File' under linux.
%      Check of input types in the M-version.
% 015: 31-Mar-2011 10:48, BUGFIX: Accept [] as input as in the Mex version.
%      Thanks to Jiro Doke, who found this bug by running the test function for
%      the M-version.
% 020: 18-Oct-2011 00:57, BUGFIX: Linux version created bad results.
%      Thanks to Daniel.
% 024: 10-Dec-2011 14:00, Care for long names under Windows in M-version.
%      Improved the unittest function for Linux. Thanks to Paul Sexton.
% 025: 09-Aug-2012 14:00, In MEX: Paths starting with "\\" can be non-UNC.
%      The former version treated "\\?\C:\<longpath>\file" as UNC path and
%      replied "\\?\UNC\?\C:\<longpath>\file".
% 032: 12-Jan-2013 21:16, 'auto', 'lean' and 'fat' style.

% Initialize: ==================================================================
% Do the work: =================================================================

% #############################################
% ### USE THE MUCH FASTER MEX ON WINDOWS!!! ###
% #############################################

% Difference between M- and Mex-version:
% - Mex does not work under MacOS/Unix.
% - Mex calls Windows API function GetFullPath.
% - Mex is much faster.

% Magix prefix for long Windows names:
if nargin < 2
   Style = 'auto';
end

% Handle cell strings:
% NOTE: It is faster to create a function @cell\GetFullPath.m under Linux, but
% under Windows this would shadow the fast C-Mex.
if isa(File, 'cell')
   for iC = 1:numel(File)
      File{iC} = GetFullPath(File{iC}, Style);
   end
   return;
end

% Check this once only:
isWIN    = strncmpi(computer, 'PC', 2);
MAX_PATH = 260;

% Warn once per session (disable this under Linux/MacOS):
persistent hasDataRead
if isempty(hasDataRead)
   % Test this once only - there is no relation to the existence of DATAREAD!
   %if isWIN
   %   Show a warning, if the slower Matlab version is used - commented, because
   %   this is not a problem and it might be even useful when the MEX-folder is
   %   not inlcuded in the path yet.
   %   warning('JSimon:GetFullPath:NoMex', ...
   %      ['GetFullPath: Using slow Matlab-version instead of fast Mex.', ...
   %       char(10), 'Compile: InstallMex GetFullPath.c']);
   %end
   
   % DATAREAD is deprecated in 2011b, but still available. In Matlab 6.5, REGEXP
   % does not know the 'split' command, therefore DATAREAD is preferred:
   hasDataRead = ~isempty(which('dataread'));
end

if isempty(File)  % Accept empty matrix as input:
   if ischar(File) || isnumeric(File)
      File = cd;
      return;
   else
      error(['JSimon:', mfilename, ':BadTypeInput1'], ...
         ['*** ', mfilename, ': Input must be a string or cell string']);
   end
end

if ischar(File) == 0  % Non-empty inputs must be strings
   error(['JSimon:', mfilename, ':BadTypeInput1'], ...
      ['*** ', mfilename, ': Input must be a string or cell string']);
end

if isWIN  % Windows: --------------------------------------------------------
   FSep = '\';
   File = strrep(File, '/', FSep);
   
   % Remove the magic key on demand, it is appended finally again:
   if strncmp(File, '\\?\', 4)
      if strncmpi(File, '\\?\UNC\', 8)
         File = ['\', File(7:length(File))];  % Two leading backslashes!
      else
         File = File(5:length(File));
      end
   end
   
   isUNC   = strncmp(File, '\\', 2);
   FileLen = length(File);
   if isUNC == 0                        % File is not a UNC path
      % Leading file separator means relative to current drive or base folder:
      ThePath = cd;
      if File(1) == FSep
         if strncmp(ThePath, '\\', 2)   % Current directory is a UNC path
            sepInd  = strfind(ThePath, '\');
            ThePath = ThePath(1:sepInd(4));
         else
            ThePath = ThePath(1:3);     % Drive letter only
         end
      end
      
      if FileLen < 2 || File(2) ~= ':'  % Does not start with drive letter
         if ThePath(length(ThePath)) ~= FSep
            if File(1) ~= FSep
               File = [ThePath, FSep, File];
            else                        % File starts with separator:
               File = [ThePath, File];
            end
         else                           % Current path ends with separator:
            if File(1) ~= FSep
               File = [ThePath, File];
            else                        % File starts with separator:
               ThePath(length(ThePath)) = [];
               File = [ThePath, File];
            end
         end
         
      elseif FileLen == 2 && File(2) == ':'   % "C:" current directory on C!
         % "C:" is the current directory on the C-disk, even if the current
         % directory is on another disk! This was ignored in Matlab 6.5, but
         % modern versions considers this strange behaviour.
         if strncmpi(ThePath, File, 2)
            File = ThePath;
         else
            try
               File = cd(cd(File));
            catch    % No MException to support Matlab6.5...
               if exist(File, 'dir')  % No idea what could cause an error then!
                  rethrow(lasterror);
               else  % Reply "K:\" for not existing disk:
                  File = [File, FSep];
               end
            end
         end
      end
   end
   
else         % Linux, MacOS: ---------------------------------------------------
   FSep = '/';
   File = strrep(File, '\', FSep);
   
   if strcmp(File, '~') || strncmp(File, '~/', 2)  % Home directory:
      HomeDir = getenv('HOME');
      if ~isempty(HomeDir)
         File(1) = [];
         File    = [HomeDir, File];
      end
      
   elseif strncmpi(File, FSep, 1) == 0
      % Append relative path to current folder:
      ThePath = cd;
      if ThePath(length(ThePath)) == FSep
         File = [ThePath, File];
      else
         File = [ThePath, FSep, File];
      end
   end
end

% Care for "\." and "\.." - no efficient algorithm, but the fast Mex is
% recommended at all!
if ~isempty(strfind(File, [FSep, '.']))
   if isWIN
      if strncmp(File, '\\', 2)  % UNC path
         index = strfind(File, '\');
         if length(index) < 4    % UNC path without separator after the folder:
            return;
         end
         Drive            = File(1:index(4));
         File(1:index(4)) = [];
      else
         Drive     = File(1:3);
         File(1:3) = [];
      end
   else  % Unix, MacOS:
      isUNC   = false;
      Drive   = FSep;
      File(1) = [];
   end
   
   hasTrailFSep = (File(length(File)) == FSep);
   if hasTrailFSep
      File(length(File)) = [];
   end
   
   if hasDataRead
      if isWIN  % Need "\\" as separator:
         C = dataread('string', File, '%s', 'delimiter', '\\');  %#ok<REMFF1>
      else
         C = dataread('string', File, '%s', 'delimiter', FSep);  %#ok<REMFF1>
      end
   else  % Use the slower REGEXP, when DATAREAD is not available anymore:
      C = regexp(File, FSep, 'split');
   end
   
   % Remove '\.\' directly without side effects:
   C(strcmp(C, '.')) = [];
   
   % Remove '\..' with the parent recursively:
   R = 1:length(C);
   for dd = reshape(find(strcmp(C, '..')), 1, [])
      index    = find(R == dd);
      R(index) = [];
      if index > 1
         R(index - 1) = [];
      end
   end
   
   if isempty(R)
      File = Drive;
      if isUNC && ~hasTrailFSep
         File(length(File)) = [];
      end
      
   elseif isWIN
      % If you have CStr2String, use the faster:
      %   File = CStr2String(C(R), FSep, hasTrailFSep);
      File = sprintf('%s\\', C{R});
      if hasTrailFSep
         File = [Drive, File];
      else
         File = [Drive, File(1:length(File) - 1)];
      end
      
   else  % Unix:
      File = [Drive, sprintf('%s/', C{R})];
      if ~hasTrailFSep
         File(length(File)) = [];
      end
   end
end

% "Very" long names under Windows:
if isWIN
   if ~ischar(Style)
      error(['JSimon:', mfilename, ':BadTypeInput2'], ...
         ['*** ', mfilename, ': Input must be a string or cell string']);
   end
   
   if (strncmpi(Style, 'a', 1) && length(File) >= MAX_PATH) || ...
         strncmpi(Style, 'f', 1)
      % Do not use [isUNC] here, because this concerns the input, which can
      % '.\File', while the current directory is an UNC path.
      if strncmp(File, '\\', 2)  % UNC path
         File = ['\\?\UNC', File(2:end)];
      else
         File = ['\\?\', File];
      end
   end
end
end % end of this internal function

%% ez.compare
% STRUCTCMP True if two structures are equal.
%     STRUCTCMP(A,B) returns logical 1 (TRUE) if structure A and B are the same
%     size, contain the same field names (case sensitive), same field sorting, and same values;
%     and logical 0 (FALSE) otherwise.
%     
%     If A is defined and you set B = A, STRUCTCMP(A,B) is not necessarily
%     true. If A's or B's field contains a NaN (Not a Number) element, STRUCTCMP returns 
%     false because NaNs are not equal to each other by definition. To considers NaN values to be equal
%     use STRUCTCMP(A,B, 'EqualNans', 'on')
%  
%     The order in which the fields of each structure were created is important. To ignore the field
%     sorting use STRUCTCMP(A,B, 'IgnoreSorting', 'on')
%
%     Field names comparison is case sensitive. To ignore any differences in letter case use 
%     STRUCTCMP(A,B, 'IgnoreCase', 'on')
%
%     STRUCTCMP(A,B, 'Report', 'on') displays a report on the command window
%  
%     See also isequal, isequalwithequalnans, eq.
%
% Author: Javier Lopez-Calderon
% email : javlopez@ucdavis.edu
% Davis, CA
% 2013
%
% 12-Sep-2013: JLC -  Added error msg when any input is not a structure.
% 12-Sep-2013: JLC -  When report is 'on' the checking loop continues until the last field (does not use "break")

function Lout = structcmp(S1, S2, varargin)
%
% Parsing inputs
%
p = inputParser;
p.FunctionName  = mfilename;
p.CaseSensitive = false;
p.addRequired('S1');
p.addRequired('S2');
p.addParamValue('Tab', 6, @isnumeric);
p.addParamValue('IgnoreCase', 'off', @ischar);
p.addParamValue('IgnoreSorting', 'off', @ischar);
p.addParamValue('EqualNans', 'off', @ischar);
p.addParamValue('Report', 'off', @ischar);
p.addParamValue('IsRecursiveCall', 'no', @ischar);
% add skip fields option
p.parse(S1, S2, varargin{:});
IsRecursiveCall = p.Results.IsRecursiveCall;
if ~isstruct(S1);error('First input argument is not a structure');end
if ~isstruct(S2);error('Second input argument is not a structure');end
ntab   = p.Results.Tab;
nS1    = length(S1);
nS2    = length(S2);
if nS1~=nS2
        Lout = false;
        fprintf('Structures have different length.\n');
        return
end % check equal length
fnameS1  = fieldnames(S1);
fnameS2  = fieldnames(S2);
nfnameS1 = length(fnameS1);
nfnameS2 = length(fnameS2);
if nfnameS1~=nfnameS2
        Lout = false;
        fprintf('Structures have different amount of fields.\n');
        return
end % check equal number of fields
[sortfnameS1 indxS1] = sort(fnameS1);
[sortfnameS2 indxS2] = sort(fnameS2);
if strcmpi(p.Results.IgnoreSorting, 'off') && ~isequal(indxS1, indxS2) 
        Lout = false;
        fprintf('Structures have different sorting order.\n');
        return
end % check equal fields' sorting
if strcmpi(p.Results.IgnoreCase, 'off')
        if ~isequal(sortfnameS1, sortfnameS2)
                Lout = false;
                fprintf('Structures have different field names (case sensitive).\n');
                return
        end % check equal field names (case sensitive)
else
        if ~isequal(lower(sortfnameS1), lower(sortfnameS2))
                Lout = false;
                fprintf('Structures have different field names.\n');
                return
        end % check equal field names
end
Lvalue = true(1,nfnameS1); % default
for kk=1:nfnameS1
        if strcmpi(p.Results.Report, 'on')
                Fcall = dbstack;callnames = {Fcall.name};
                tabstr = blanks(ntab*sum(ismember(callnames, {'structcmp'}))-1);
        end % check number of recursive calls
        try, RS1 = S1.(sortfnameS1{kk}); catch, if nS1==0, RS1 = 'Attention:EmptyStruct'; end; end
        try, RS2 = S2.(sortfnameS2{kk}); catch, if nS2==0, RS2 = 'Attention:EmptyStruct'; end; end
        if isstruct(RS1) && isstruct(RS2)
                IsRecursiveCall = 'yes';
                if strcmpi(p.Results.Report, 'on')
                        fprintf('%sComparing sub-structures "%s" and "%s" : \n', tabstr, sortfnameS1{kk}, sortfnameS2{kk});
                end % print report
                Lvalue(kk) = structcmp(RS1, RS2, 'Tab',ntab, 'IgnoreCase', p.Results.IgnoreCase, 'IgnoreSorting', p.Results.IgnoreSorting, 'EqualNans', p.Results.EqualNans, 'Report', p.Results.Report, 'IsRecursiveCall', IsRecursiveCall); % recursive calls in case of substructure
        elseif ~isstruct(RS1) && ~isstruct(RS2)
                IsRecursiveCall = 'no';
                if strcmpi(p.Results.Report, 'on')
                        fprintf('%sComparing contains of fields %s and %s : \n', tabstr, sortfnameS1{kk}, sortfnameS2{kk});
                end     % print report           
                if strcmpi(p.Results.EqualNans, 'off')
                        if ~isequal(RS1, RS2) | ~strcmp(class(RS1),class(RS2));Lvalue(kk)=false;else Lvalue(kk)=true; end
                else                        
                        if ~isequaln(RS1, RS2) | ~strcmp(class(RS1),class(RS2));Lvalue(kk) = false;else Lvalue(kk)=true;end
                end % check equal values (including NaNs)               
        else
                IsRecursiveCall = 'no';
                if strcmpi(p.Results.Report, 'on')
                        fprintf('%sComparing %s and %s : \n', tabstr, sortfnameS1{kk}, sortfnameS2{kk});
                end % print report
                Lvalue(kk) = false;
        end
        if strcmpi(p.Results.Report, 'on')
            if strcmpi(IsRecursiveCall, 'no')
                if Lvalue(kk); fprintf('\bSame.\n');else fprintf('\b------>Diff!\n');end % print report
            end
        else
                if ~Lvalue(kk);break;end
        end 
end
Lout = all(Lvalue);
end % end of this internal function

%% ez.printstruct
% ==========================================================================
% SUBFUNCTIONS ------------------------------------------------------------=
% ==========================================================================
% usage:
% if nargin < 3, mfile_showhelp; return; end
function mfile_showhelp(varargin)
    % MFILE_SHOWHELP
    ST = dbstack('-completenames');
    if isempty(ST), fprintf('\nYou must call this within a function\n\n'); return; end
    eval(sprintf('help %s', ST(2).name));
end

function argstruct = setargs(defaults, optargs)
    % SETARGS Name/value parsing and assignment of varargin with default values
    %
    % This is a utility for setting the value of optional arguments to a
    % function. The first argument is required and should be a cell array of
    % "name, default value" pairs for all optional arguments. The second
    % argument is optional and should be a cell array of "name, custom value"
    % pairs for at least one of the optional arguments.
    %
    %  USAGE: argstruct = setargs(defaults, args)
    % __________________________________________________________________________
    %  OUTPUT
    %
    %   argstruct: structure containing the final argument values
    % __________________________________________________________________________
    %  INPUTS
    %
    %   defaults:
    %       cell array of "name, default value" pairs for all optional arguments
    %
    %   optargs [optional]
    %       cell array of "name, custom value" pairs for at least one of the
    %       optional arguments. this will typically be the "varargin" array.
    % __________________________________________________________________________
    %  USAGE EXAMPLE (WITHIN FUNCTION)
    %
    %     defaults    = {'arg1', 0, 'arg2', 'words', 'arg3', rand};
    %     argstruct   = setargs(defaults, varargin)
    %
    if nargin < 1, mfile_showhelp; return; end
    if nargin < 2, optargs = []; end
    defaults = reshape(defaults, 2, length(defaults)/2)';
    if ~isempty(optargs)
        if mod(length(optargs), 2)
            error('Optional inputs must be entered as Name, Value pairs, e.g., myfunction(''name'', value)');
        end
        arg = reshape(optargs, 2, length(optargs)/2)';
        for i = 1:size(arg,1)
           idx = strncmpi(defaults(:,1), arg{i,1}, length(arg{i,1}));
           if sum(idx) > 1
               error(['Input "%s" matches multiple valid inputs:' repmat('  %s', 1, sum(idx))], arg{i,1}, defaults{idx, 1});
           elseif ~any(idx)
               error('Input "%s" does not match a valid input.', arg{i,1});
           else
               defaults{idx,2} = arg{i,2};
           end
        end
    end
    for i = 1:size(defaults,1), assignin('caller', defaults{i,1}, defaults{i,2}); end
    if nargout>0, argstruct = cell2struct(defaults(:,2), defaults(:,1)); end
end
% ==========================================================================
% ADAPTED FROM FROM STRUCDISP - fileexchange/13831-structure-display -------
% ==========================================================================
function listStr  = recFieldPrint(Structure, indent, depth, printValues, maxArrayLength, structname, sortfields)
    % RECFIELDPRINT Recursive printing of a structure variable
    %   This function and its dependencies were taken from:
    %       STRUCDISP.m by
    %       Contact author: B. Roossien <roossien@ecn.nl>
    %       (c) ECN 2007-2008
    %       Version 1.3.0
    %

    if sortfields, Structure = orderfields(Structure); end

    listStr = {};
    if length(Structure) > 1
        if (printValues == 0)
            varStr = createArraySize(Structure, structname);
            listStr = [{' '}; {[structname, varStr]}];
            body = recFieldPrint(Structure(1), indent, depth, ...
                                 printValues, maxArrayLength, '', sortfields);
            listStr = [listStr; body];
        else
            for iStruc = 1 : length(Structure)
                listStr = [listStr; {' '}; {sprintf('%s(%d)', structname, iStruc)}];
                body = recFieldPrint(Structure(iStruc), indent, depth, ...
                                     printValues, maxArrayLength, '', sortfields);
                listStr = [listStr; body];
            end
        end
        return
    end

    fields      = fieldnames(Structure);
    isStruct    = structfun(@isstruct, Structure);
    strucFields = fields(isStruct == 1);
    strIndent   = getIndentation(indent + 1);
    listStr     = [listStr; {strIndent}];
    strIndent   = getIndentation(indent);
    for iField = 1 : length(strucFields)

        fieldName = cell2mat(strucFields(iField));
        Field =  Structure.(fieldName);

        % Empty structure
        if isempty(Field)
            strSize = createArraySize(Field, 'Structure');
            line = sprintf('%s   |--- %s :%s', ...
                           strIndent, fieldName, strSize);
            listStr = [listStr; {line}];
        % Scalar structure
        elseif isscalar(Field)
            line = sprintf('%s   |--- %s', strIndent, fieldName);
            % Recall this function if the tree depth is not reached yet
            if (depth < 0) || (indent + 1 < depth)
                lines = recFieldPrint(Field, indent + 1, depth, ...
                                      printValues, maxArrayLength, '', sortfields);
                listStr = [listStr; {line}; lines];
            else
                listStr = [listStr; {line}];
            end
        % Short vector structure of which the values should be printed
        elseif (isvector(Field)) &&  ...
               (printValues > 0) && ...
               (length(Field) < maxArrayLength) && ...
               ((depth < 0) || (indent + 1 < depth))
            % Use a for-loop to print all structures in the array
            for iFieldElement = 1 : length(Field)
                line = sprintf('%s   |--- %s(%g)', ...
                               strIndent, fieldName, iFieldElement);
                lines = recFieldPrint(Field(iFieldElement), indent + 1, ...
                                     depth, printValues, maxArrayLength, '', sortfields);
                listStr = [listStr; {line}; lines];
                if iFieldElement ~= length(Field)
                    listStr = [listStr; {[strIndent '   |    ']}];
                end
            end
        % Structure is a matrix or long vector
        % No values have to be printed or depth limit is reached
        else
            varStr = createArraySize(Field, 'Structure');
            line = sprintf('%s   |--- %s :%s', ...
                           strIndent, fieldName, varStr);
            lines = recFieldPrint(Field(1), indent + 1, depth, ...
                                  0, maxArrayLength, '', sortfields);
            listStr = [listStr; {line}; lines];
        end
        % Some extra blank lines to increase readability
        listStr = [listStr; {[strIndent '   |    ']}];

    end % End iField for-loop
    % Field Filler
    % To properly align the field names, a filler is required. To know how long
    % the filler must be, the length of the longest fieldname must be found.
    % Because 'fields' is a cell array, the function 'cellfun' can be used to
    % extract the lengths of all fields.
    maxFieldLength = max(cellfun(@length, fields));
    % Print non-structure fields without values
    % Print non-structure fields without the values. This can be done very
    % quick.
    if printValues == 0
        noStrucFields = fields(isStruct == 0);
        for iField  = 1 : length(noStrucFields)
            Field   = cell2mat(noStrucFields(iField));
            filler  = char(ones(1, maxFieldLength - length(Field) + 2) * 45);
            listStr = [listStr; {[strIndent '   |' filler ' ' Field]}];
        end
        return
    end
    % Select non-structure fields (to print with values)
    % Select fields that are not a structure and group them by data type. The
    % following groups are distinguished:
    %   - characters and strings
    %   - numeric arrays
    %   - logical
    %   - empty arrays
    %   - matrices
    %   - numeric scalars
    %   - cell arrays
    %   - other data types
    % Character or string (array of characters)
    isChar        = structfun(@ischar, Structure);
    charFields    = fields(isChar == 1);
    % Numeric fields
    isNumeric     = structfun(@isnumeric, Structure);
    % Numeric scalars
    isScalar      = structfun(@isscalar, Structure);
    isScalar      = isScalar .* isNumeric;
    scalarFields  = fields(isScalar == 1);
    % Numeric vectors (arrays)
    isVector      = structfun(@isvector, Structure);
    isVector      = isVector .* isNumeric .* not(isScalar);
    vectorFields  = fields(isVector == 1);
    % Logical fields
    isLogical     = structfun(@islogical, Structure);
    logicalFields = fields(isLogical == 1);
    % Empty arrays
    isEmpty       = structfun(@isempty, Structure);
    emptyFields   = fields(isEmpty == 1);
    % Numeric matrix with dimension size 2 or higher
    isMatrix      = structfun(@(x) ndims(x) >= 2, Structure);
    isMatrix      = isMatrix .* isNumeric .* not(isVector) .* not(isScalar) .* not(isEmpty);
    matrixFields  = fields(isMatrix == 1);
    % Cell array
    isCell        = structfun(@iscell, Structure);
    cellFields    = fields(isCell == 1);
    % Datatypes that are not checked for
    isOther       = not(isChar + isNumeric + isCell + isStruct + isLogical + isEmpty);
    otherFields   = fields(isOther == 1);
    % Print non-structure fields
    % Print all the selected non structure fields
    % - Strings are printed to a certain amount of characters
    % - Vectors are printed as long as they are shorter than maxArrayLength
    % - Matrices are printed if they have less elements than maxArrayLength
    % - The values of cells are not printed
    % Start with printing strings and characters. To avoid the display screen
    % becoming a mess, the part of the string that is printed is limited to 31
    % characters. In the future this might become an optional parameter in this
    % function, but for now, it is placed in the code itself.
    % if the string is longer than 31 characters, only the first 31  characters
    % are printed, plus three dots to denote that the string is longer than
    % printed.
    maxStrLength = 31;
    for iField = 1 : length(charFields)
        Field   = cell2mat(charFields(iField));
        filler = char(ones(1, maxFieldLength - length(Field) + 2) * 45);
        if (size(Structure.(Field), 1) > 1) && (size(Structure.(Field), 2) > 1)
            varStr = createArraySize(Structure.(Field), 'char');
        elseif length(Field) > maxStrLength
            Val   = Structure.(Field);
            varStr = sprintf(' ''%s...''', Val(1:end));
        else
            varStr = sprintf(' ''%s''', Structure.(Field));
        end
        listStr = [listStr; {[strIndent '   |' filler ' ' Field ' :' varStr]}];
    end
    % Print empty fields
    for iField = 1 : length(emptyFields)
        Field = cell2mat(emptyFields(iField));
        filler = char(ones(1, maxFieldLength - length(Field) + 2) * 45);
        listStr = [listStr; {[strIndent '   |' filler ' ' Field ' : [ ]' ]}];
    end
    % Print logicals. If it is a scalar, print true/false, else print vector
    % information
    for iField = 1 : length(logicalFields)
        Field = cell2mat(logicalFields(iField));
        filler = char(ones(1, maxFieldLength - length(Field) + 2) * 45);
        if isscalar(Structure.(Field))
            logicalValue = {'False', 'True'};
            varStr = sprintf(' %s', logicalValue{Structure.(Field) + 1});
        else
            varStr = createArraySize(Structure.(Field), 'Logic array');
        end
        listStr = [listStr; {[strIndent '   |' filler ' ' Field ' :' varStr]}];
    end
    % Print numeric scalar field. The %g format is used, so that integers,
    % floats and exponential numbers are printed in their own format.
    for iField = 1 : length(scalarFields)
        Field = cell2mat(scalarFields(iField));
        filler = char(ones(1, maxFieldLength - length(Field) + 2) * 45);
        varStr = sprintf(' %g', Structure.(Field));
        listStr = [listStr; {[strIndent '   |' filler ' ' Field ' :' varStr]}];
    end
    % Print numeric array. If the length of the array is smaller then
    % maxArrayLength, then the values are printed. Else, print the length of
    % the array.
    for iField = 1 : length(vectorFields)
        Field = cell2mat(vectorFields(iField));
        filler = char(ones(1, maxFieldLength - length(Field) + 2) * 45);
        if length(Structure.(Field)) > maxArrayLength
            varStr = createArraySize(Structure.(Field), 'Array');
        else
            varStr = sprintf('%g ', Structure.(Field));
            varStr = ['[' varStr(1:length(varStr) - 1) ']'];
        end
        listStr = [listStr; {[strIndent '   |' filler ' ' Field ' : ' varStr]}];
    end
    % Print numeric matrices. If the matrix is two-dimensional and has more
    % than maxArrayLength elements, only its size is printed.
    % If the matrix is 'small', the elements are printed in a matrix structure.
    % The top and the bottom of the matrix is indicated by a horizontal line of
    % dashes. The elements are also lined out by using a fixed format
    % (%#10.2e). Because the name of the matrix is only printed on the first
    % line, the space is occupied by this name must be filled up on the other
    % lines. This is done by defining a 'filler2'.
    % This method was developed by S. Wegerich.
    for iField = 1 : length(matrixFields)
        Field = cell2mat(matrixFields(iField));
        filler = char(ones(1, maxFieldLength - length(Field) + 2) * 45);
        if numel(Structure.(Field)) > maxArrayLength
            varStr = createArraySize(Structure.(Field), 'Array');
            varCell = {[strIndent '   |' filler ' ' Field ' :' varStr]};
        else
            matrixSize = size(Structure.(Field));
            filler2 = char(ones(1, maxFieldLength + 6) * 32);
            dashes = char(ones(1, 12 * matrixSize(2) + 1) * 45);
            varCell = {[strIndent '   |' filler2 dashes]};

            % first line with field name
            varStr = sprintf('%#10.2e |', Structure.(Field)(1, :));
            varCell = [varCell; {[strIndent '   |' filler ' ' ...
                                  Field ' : |' varStr]}];
            % second and higher number rows
            for j = 2 : matrixSize(1)
                varStr = sprintf('%#10.2e |', Structure.(Field)(j, :));
                varCell = [varCell; {[strIndent '   |' filler2 '|' varStr]}];
            end
            varCell = [varCell; {[strIndent '   |' filler2 dashes]}];

        end

        listStr = [listStr; varCell];
    end
    % Print cell array information, i.e. the size of the cell array. The
    % content of the cell array is not printed.
    for iField = 1 : length(cellFields)
        Field = cell2mat(cellFields(iField));
        filler = char(ones(1, maxFieldLength - length(Field) + 2) * 45);
        varStr = createArraySize(Structure.(Field), 'Cell');
        listStr = [listStr; {[strIndent '   |' filler ' ' Field ' :' varStr]}];
    end
    % Print unknown datatypes. These include objects and user-defined classes
    for iField = 1 : length(otherFields)
        Field = cell2mat(otherFields(iField));
        filler = char(ones(1, maxFieldLength - length(Field) + 2) * 45);
        varStr = createArraySize(Structure.(Field), 'Unknown');
        listStr = [listStr; {[strIndent '   |' filler ' ' Field ' :' varStr]}];
    end
    end
function str    = getIndentation(indent)
        x = '   |    ';
        str = '';

        for i = 1 : indent
            str = cat(2, str, x);
        end
    end
function varStr = createArraySize(varName, type)
        varSize = size(varName);

        arraySizeStr = sprintf('%gx', varSize);
        arraySizeStr(length(arraySizeStr)) = [];

        varStr = [' [' arraySizeStr ' ' type ']'];
    end
% end of this internal function

%% ez.pprint
% credits: http://www.mathworks.com/matlabcentral/fileexchange/24093-cprintf-display-formatted-colored-text-in-the-command-window
function count = cprintf(style,format,varargin)
% CPRINTF displays styled formatted text in the Command Window
%
% Syntax:
%    count = cprintf(style,format,...)
%
% Description:
%    CPRINTF processes the specified text using the exact same FORMAT
%    arguments accepted by the built-in SPRINTF and FPRINTF functions.
%
%    CPRINTF then displays the text in the Command Window using the
%    specified STYLE argument. The accepted styles are those used for
%    Matlab's syntax highlighting (see: File / Preferences / Colors / 
%    M-file Syntax Highlighting Colors), and also user-defined colors.
%
%    The possible pre-defined STYLE names are:
%
%       'Text'                 - default: black
%       'Keywords'             - default: blue
%       'Comments'             - default: green
%       'Strings'              - default: purple
%       'UnterminatedStrings'  - default: dark red
%       'SystemCommands'       - default: orange
%       'Errors'               - default: light red
%       'Hyperlinks'           - default: underlined blue
%
%       'Black','Cyan','Magenta','Blue','Green','Red','Yellow','White'
%
%    STYLE beginning with '-' or '_' will be underlined. For example:
%          '-Blue' is underlined blue, like 'Hyperlinks';
%          '_Comments' is underlined green etc.
%
%    STYLE beginning with '*' will be bold (R2011b+ only). For example:
%          '*Blue' is bold blue;
%          '*Comments' is bold green etc.
%    Note: Matlab does not currently support both bold and underline,
%          only one of them can be used in a single cprintf command. But of
%          course bold and underline can be mixed by using separate commands.
%
%    STYLE also accepts a regular Matlab RGB vector, that can be underlined
%    and bolded: -[0,1,1] means underlined cyan, '*[1,0,0]' is bold red.
%
%    STYLE is case-insensitive and accepts unique partial strings just
%    like handle property names.
%
%    CPRINTF by itself, without any input parameters, displays a demo
%
% Example:
%    cprintf;   % displays the demo
%    cprintf('text',   'regular black text');
%    cprintf('hyper',  'followed %s','by');
%    cprintf('key',    '%d colored', 4);
%    cprintf('-comment','& underlined');
%    cprintf('err',    'elements\n');
%    cprintf('cyan',   'cyan');
%    cprintf('_green', 'underlined green');
%    cprintf(-[1,0,1], 'underlined magenta');
%    cprintf([1,0.5,0],'and multi-\nline orange\n');
%    cprintf('*blue',  'and *bold* (R2011b+ only)\n');
%    cprintf('string');  % same as fprintf('string') and cprintf('text','string')
%
% Bugs and suggestions:
%    Please send to Yair Altman (altmany at gmail dot com)
%
% Warning:
%    This code heavily relies on undocumented and unsupported Matlab
%    functionality. It works on Matlab 7+, but use at your own risk!
%
%    A technical description of the implementation can be found at:
%    <a href="http://undocumentedmatlab.com/blog/cprintf/">http://UndocumentedMatlab.com/blog/cprintf/</a>
%
% Limitations:
%    1. In R2011a and earlier, a single space char is inserted at the
%       beginning of each CPRINTF text segment (this is ok in R2011b+).
%
%    2. In R2011a and earlier, consecutive differently-colored multi-line
%       CPRINTFs sometimes display incorrectly on the bottom line.
%       As far as I could tell this is due to a Matlab bug. Examples:
%         >> cprintf('-str','under\nline'); cprintf('err','red\n'); % hidden 'red', unhidden '_'
%         >> cprintf('str','regu\nlar'); cprintf('err','red\n'); % underline red (not purple) 'lar'
%
%    3. Sometimes, non newline ('\n')-terminated segments display unstyled
%       (black) when the command prompt chevron ('>>') regains focus on the
%       continuation of that line (I can't pinpoint when this happens). 
%       To fix this, simply newline-terminate all command-prompt messages.
%
%    4. In R2011b and later, the above errors appear to be fixed. However,
%       the last character of an underlined segment is not underlined for
%       some unknown reason (add an extra space character to make it look better)
%
%    5. In old Matlab versions (e.g., Matlab 7.1 R14), multi-line styles
%       only affect the first line. Single-line styles work as expected.
%       R14 also appends a single space after underlined segments.
%
%    6. Bold style is only supported on R2011b+, and cannot also be underlined.
%
% Change log:
%    2012-08-09: Graceful degradation support for deployed (compiled) and non-desktop applications; minor bug fixes
%    2012-08-06: Fixes for R2012b; added bold style; accept RGB string (non-numeric) style
%    2011-11-27: Fixes for R2011b
%    2011-08-29: Fix by Danilo (FEX comment) for non-default text colors
%    2011-03-04: Performance improvement
%    2010-06-27: Fix for R2010a/b; fixed edge case reported by Sharron; CPRINTF with no args runs the demo
%    2009-09-28: Fixed edge-case problem reported by Swagat K
%    2009-05-28: corrected nargout behavior sugegsted by Andreas Gäb
%    2009-05-13: First version posted on <a href="http://www.mathworks.com/matlabcentral/fileexchange/authors/27420">MathWorks File Exchange</a>
%
% See also:
%    sprintf, fprintf

% License to use and modify this code is granted freely to all interested, as long as the original author is
% referenced and attributed as such. The original author maintains the right to be solely associated with this work.

% Programmed and Copyright by Yair M. Altman: altmany(at)gmail.com
% $Revision: 1.08 $  $Date: 2012/10/17 21:41:09 $

  persistent majorVersion minorVersion
  if isempty(majorVersion)
      %v = version; if str2double(v(1:3)) <= 7.1
      %majorVersion = str2double(regexprep(version,'^(\d+).*','$1'));
      %minorVersion = str2double(regexprep(version,'^\d+\.(\d+).*','$1'));
      %[a,b,c,d,versionIdStrs]=regexp(version,'^(\d+)\.(\d+).*');  %#ok unused
      v = sscanf(version, '%d.', 2);
      majorVersion = v(1); %str2double(versionIdStrs{1}{1});
      minorVersion = v(2); %str2double(versionIdStrs{1}{2});
  end

  % The following is for debug use only:
  %global docElement txt el
  if ~exist('el','var') || isempty(el),  el=handle([]);  end  %#ok mlint short-circuit error ("used before defined")
  if nargin<1, showDemo(majorVersion,minorVersion); return;  end
  if isempty(style),  return;  end
  if all(ishandle(style)) && length(style)~=3
      dumpElement(style);
      return;
  end

  % Process the text string
  if nargin<2, format = style; style='text';  end
  %error(nargchk(2, inf, nargin, 'struct'));
  %str = sprintf(format,varargin{:});

  % In compiled mode
  try useDesktop = usejava('desktop'); catch, useDesktop = false; end
  if isdeployed | ~useDesktop %#ok<OR2> - for Matlab 6 compatibility
      % do not display any formatting - use simple fprintf()
      % See: http://undocumentedmatlab.com/blog/bold-color-text-in-the-command-window/#comment-103035
      % Also see: https://mail.google.com/mail/u/0/?ui=2&shva=1#all/1390a26e7ef4aa4d
      % Also see: https://mail.google.com/mail/u/0/?ui=2&shva=1#all/13a6ed3223333b21
      count1 = fprintf(format,varargin{:});
  else
      % Else (Matlab desktop mode)
      % Get the normalized style name and underlining flag
      [underlineFlag, boldFlag, style] = processStyleInfo(style);

      % Set hyperlinking, if so requested
      if underlineFlag
          format = ['<a href="">' format '</a>'];

          % Matlab 7.1 R14 (possibly a few newer versions as well?)
          % have a bug in rendering consecutive hyperlinks
          % This is fixed by appending a single non-linked space
          if majorVersion < 7 || (majorVersion==7 && minorVersion <= 1)
              format(end+1) = ' ';
          end
      end

      % Set bold, if requested and supported (R2011b+)
      if boldFlag
          if (majorVersion > 7 || minorVersion >= 13)
              format = ['<strong>' format '</strong>'];
          else
              boldFlag = 0;
          end
      end

      % Get the current CW position
      cmdWinDoc = com.mathworks.mde.cmdwin.CmdWinDocument.getInstance;
      lastPos = cmdWinDoc.getLength;

      % If not beginning of line
      bolFlag = 0;  %#ok
      %if docElement.getEndOffset - docElement.getStartOffset > 1
          % Display a hyperlink element in order to force element separation
          % (otherwise adjacent elements on the same line will be merged)
          if majorVersion<7 || (majorVersion==7 && minorVersion<13)
              if ~underlineFlag
                  fprintf('<a href=""> </a>');  %fprintf('<a href=""> </a>\b');
              elseif format(end)~=10  % if no newline at end
                  fprintf(' ');  %fprintf(' \b');
              end
          end
          %drawnow;
          bolFlag = 1;
      %end

      % Get a handle to the Command Window component
      mde = com.mathworks.mde.desk.MLDesktop.getInstance;
      cw = mde.getClient('Command Window');
      xCmdWndView = cw.getComponent(0).getViewport.getComponent(0);

      % Store the CW background color as a special color pref
      % This way, if the CW bg color changes (via File/Preferences), 
      % it will also affect existing rendered strs
      com.mathworks.services.Prefs.setColorPref('CW_BG_Color',xCmdWndView.getBackground);

      % Display the text in the Command Window
      count1 = fprintf(2,format,varargin{:});

      %awtinvoke(cmdWinDoc,'remove',lastPos,1);   % TODO: find out how to remove the extra '_'
      drawnow;  % this is necessary for the following to work properly (refer to Evgeny Pr in FEX comment 16/1/2011)
      docElement = cmdWinDoc.getParagraphElement(lastPos+1);
      if majorVersion<7 || (majorVersion==7 && minorVersion<13)
          if bolFlag && ~underlineFlag
              % Set the leading hyperlink space character ('_') to the bg color, effectively hiding it
              % Note: old Matlab versions have a bug in hyperlinks that need to be accounted for...
              %disp(' '); dumpElement(docElement)
              setElementStyle(docElement,'CW_BG_Color',1+underlineFlag,majorVersion,minorVersion); %+getUrlsFix(docElement));
              %disp(' '); dumpElement(docElement)
              el(end+1) = handle(docElement);  %#ok used in debug only
          end

          % Fix a problem with some hidden hyperlinks becoming unhidden...
          fixHyperlink(docElement);
          %dumpElement(docElement);
      end

      % Get the Document Element(s) corresponding to the latest fprintf operation
      while docElement.getStartOffset < cmdWinDoc.getLength
          % Set the element style according to the current style
          %disp(' '); dumpElement(docElement)
          specialFlag = underlineFlag | boldFlag;
          setElementStyle(docElement,style,specialFlag,majorVersion,minorVersion);
          %disp(' '); dumpElement(docElement)
          docElement2 = cmdWinDoc.getParagraphElement(docElement.getEndOffset+1);
          if isequal(docElement,docElement2),  break;  end
          docElement = docElement2;
          %disp(' '); dumpElement(docElement)
      end

      % Force a Command-Window repaint
      % Note: this is important in case the rendered str was not '\n'-terminated
      xCmdWndView.repaint;

      % The following is for debug use only:
      el(end+1) = handle(docElement);  %#ok used in debug only
      %elementStart  = docElement.getStartOffset;
      %elementLength = docElement.getEndOffset - elementStart;
      %txt = cmdWinDoc.getText(elementStart,elementLength);
  end

  if nargout
      count = count1;
  end
  return;  % debug breakpoint
end

% Process the requested style information
function [underlineFlag,boldFlag,style] = processStyleInfo(style)
  underlineFlag = 0;
  boldFlag = 0;

  % First, strip out the underline/bold markers
  if ischar(style)
      % Styles containing '-' or '_' should be underlined (using a no-target hyperlink hack)
      %if style(1)=='-'
      underlineIdx = (style=='-') | (style=='_');
      if any(underlineIdx)
          underlineFlag = 1;
          %style = style(2:end);
          style = style(~underlineIdx);
      end

      % Check for bold style (only if not underlined)
      boldIdx = (style=='*');
      if any(boldIdx)
          boldFlag = 1;
          style = style(~boldIdx);
      end
      if underlineFlag && boldFlag
          warning('YMA:cprintf:BoldUnderline','Matlab does not support both bold & underline')
      end

      % Check if the remaining style sting is a numeric vector
      %styleNum = str2num(style); %#ok<ST2NM>  % not good because style='text' is evaled!
      %if ~isempty(styleNum)
      if any(style==' ' | style==',' | style==';')
          style = str2num(style); %#ok<ST2NM>
      end
  end

  % Style = valid matlab RGB vector
  if isnumeric(style) && length(style)==3 && all(style<=1) && all(abs(style)>=0)
      if any(style<0)
          underlineFlag = 1;
          style = abs(style);
      end
      style = getColorStyle(style);

  elseif ~ischar(style)
      error('YMA:cprintf:InvalidStyle','Invalid style - see help section for a list of valid style values')

  % Style name
  else
      % Try case-insensitive partial/full match with the accepted style names
      validStyles = {'Text','Keywords','Comments','Strings','UnterminatedStrings','SystemCommands','Errors', ...
                     'Black','Cyan','Magenta','Blue','Green','Red','Yellow','White', ...
                     'Hyperlinks'};
      matches = find(strncmpi(style,validStyles,length(style)));

      % No match - error
      if isempty(matches)
          error('YMA:cprintf:InvalidStyle','Invalid style - see help section for a list of valid style values')

      % Too many matches (ambiguous) - error
      elseif length(matches) > 1
          error('YMA:cprintf:AmbigStyle','Ambiguous style name - supply extra characters for uniqueness')

      % Regular text
      elseif matches == 1
          style = 'ColorsText';  % fixed by Danilo, 29/8/2011

      % Highlight preference style name
      elseif matches < 8
          style = ['Colors_M_' validStyles{matches}];

      % Color name
      elseif matches < length(validStyles)
          colors = [0,0,0; 0,1,1; 1,0,1; 0,0,1; 0,1,0; 1,0,0; 1,1,0; 1,1,1];
          requestedColor = colors(matches-7,:);
          style = getColorStyle(requestedColor);

      % Hyperlink
      else
          style = 'Colors_HTML_HTMLLinks';  % CWLink
          underlineFlag = 1;
      end
  end
end

% Convert a Matlab RGB vector into a known style name (e.g., '[255,37,0]')
function styleName = getColorStyle(rgb)
  intColor = int32(rgb*255);
  javaColor = java.awt.Color(intColor(1), intColor(2), intColor(3));
  styleName = sprintf('[%d,%d,%d]',intColor);
  com.mathworks.services.Prefs.setColorPref(styleName,javaColor);
end

% Fix a bug in some Matlab versions, where the number of URL segments
% is larger than the number of style segments in a doc element
function delta = getUrlsFix(docElement)  %#ok currently unused
  tokens = docElement.getAttribute('SyntaxTokens');
  links  = docElement.getAttribute('LinkStartTokens');
  if length(links) > length(tokens(1))
      delta = length(links) > length(tokens(1));
  else
      delta = 0;
  end
end

% fprintf(2,str) causes all previous '_'s in the line to become red - fix this
function fixHyperlink(docElement)
  try
      tokens = docElement.getAttribute('SyntaxTokens');
      urls   = docElement.getAttribute('HtmlLink');
      urls   = urls(2);
      links  = docElement.getAttribute('LinkStartTokens');
      offsets = tokens(1);
      styles  = tokens(2);
      doc = docElement.getDocument;

      % Loop over all segments in this docElement
      for idx = 1 : length(offsets)-1
          % If this is a hyperlink with no URL target and starts with ' ' and is collored as an error (red)...
          if strcmp(styles(idx).char,'Colors_M_Errors')
              character = char(doc.getText(offsets(idx)+docElement.getStartOffset,1));
              if strcmp(character,' ')
                  if isempty(urls(idx)) && links(idx)==0
                      % Revert the style color to the CW background color (i.e., hide it!)
                      styles(idx) = java.lang.String('CW_BG_Color');
                  end
              end
          end
      end
  catch
      % never mind...
  end
end

% Set an element to a particular style (color)
function setElementStyle(docElement,style,specialFlag, majorVersion,minorVersion)
  %global tokens links urls urlTargets  % for debug only
  global oldStyles
  if nargin<3,  specialFlag=0;  end
  % Set the last Element token to the requested style:
  % Colors:
  tokens = docElement.getAttribute('SyntaxTokens');
  try
      styles = tokens(2);
      oldStyles{end+1} = styles.cell;

      % Correct edge case problem
      extraInd = double(majorVersion>7 || (majorVersion==7 && minorVersion>=13));  % =0 for R2011a-, =1 for R2011b+
      %{
      if ~strcmp('CWLink',char(styles(end-hyperlinkFlag))) && ...
          strcmp('CWLink',char(styles(end-hyperlinkFlag-1)))
         extraInd = 0;%1;
      end
      hyperlinkFlag = ~isempty(strmatch('CWLink',tokens(2)));
      hyperlinkFlag = 0 + any(cellfun(@(c)(~isempty(c)&&strcmp(c,'CWLink')),tokens(2).cell));
      %}

      styles(end-extraInd) = java.lang.String('');
      styles(end-extraInd-specialFlag) = java.lang.String(style);  %#ok apparently unused but in reality used by Java
      if extraInd
          styles(end-specialFlag) = java.lang.String(style);
      end

      oldStyles{end} = [oldStyles{end} styles.cell];
  catch
      % never mind for now
  end
  
  % Underlines (hyperlinks):
  %{
  links = docElement.getAttribute('LinkStartTokens');
  if isempty(links)
      %docElement.addAttribute('LinkStartTokens',repmat(int32(-1),length(tokens(2)),1));
  else
      %TODO: remove hyperlink by setting the value to -1
  end
  %}

  % Correct empty URLs to be un-hyperlinkable (only underlined)
  urls = docElement.getAttribute('HtmlLink');
  if ~isempty(urls)
      urlTargets = urls(2);
      for urlIdx = 1 : length(urlTargets)
          try
              if urlTargets(urlIdx).length < 1
                  urlTargets(urlIdx) = [];  % '' => []
              end
          catch
              % never mind...
              a=1;  %#ok used for debug breakpoint...
          end
      end
  end
  
  % Bold: (currently unused because we cannot modify this immutable int32 numeric array)
  %{
  try
      %hasBold = docElement.isDefined('BoldStartTokens');
      bolds = docElement.getAttribute('BoldStartTokens');
      if ~isempty(bolds)
          %docElement.addAttribute('BoldStartTokens',repmat(int32(1),length(bolds),1));
      end
  catch
      % never mind - ignore...
      a=1;  %#ok used for debug breakpoint...
  end
  %}
  
  return;  % debug breakpoint
end

% Display information about element(s)
function dumpElement(docElements)
  %return;
  numElements = length(docElements);
  cmdWinDoc = docElements(1).getDocument;
  for elementIdx = 1 : numElements
      if numElements > 1,  fprintf('Element #%d:\n',elementIdx);  end
      docElement = docElements(elementIdx);
      if ~isjava(docElement),  docElement = docElement.java;  end
      %docElement.dump(java.lang.System.out,1)
      disp(' ');
      disp(docElement)
      tokens = docElement.getAttribute('SyntaxTokens');
      if isempty(tokens),  continue;  end
      links = docElement.getAttribute('LinkStartTokens');
      urls  = docElement.getAttribute('HtmlLink');
      try bolds = docElement.getAttribute('BoldStartTokens'); catch, bolds = []; end
      txt = {};
      tokenLengths = tokens(1);
      for tokenIdx = 1 : length(tokenLengths)-1
          tokenLength = diff(tokenLengths(tokenIdx+[0,1]));
          if (tokenLength < 0)
              tokenLength = docElement.getEndOffset - docElement.getStartOffset - tokenLengths(tokenIdx);
          end
          txt{tokenIdx} = cmdWinDoc.getText(docElement.getStartOffset+tokenLengths(tokenIdx),tokenLength).char;  %#ok
      end
      lastTokenStartOffset = docElement.getStartOffset + tokenLengths(end);
      txt{end+1} = cmdWinDoc.getText(lastTokenStartOffset, docElement.getEndOffset-lastTokenStartOffset).char;  %#ok
      %cmdWinDoc.uiinspect
      %docElement.uiinspect
      txt = strrep(txt',sprintf('\n'),'\n');
      try
          data = [tokens(2).cell m2c(tokens(1)) m2c(links) m2c(urls(1)) cell(urls(2)) m2c(bolds) txt];
          if elementIdx==1
              disp('    SyntaxTokens(2,1) - LinkStartTokens - HtmlLink(1,2) - BoldStartTokens - txt');
              disp('    ==============================================================================');
          end
      catch
          try
              data = [tokens(2).cell m2c(tokens(1)) m2c(links) txt];
          catch
              disp([tokens(2).cell m2c(tokens(1)) txt]);
              try
                  data = [m2c(links) m2c(urls(1)) cell(urls(2))];
              catch
                  % Mtlab 7.1 only has urls(1)...
                  data = [m2c(links) urls.cell];
              end
          end
      end
      disp(data)
  end
end

% Utility function to convert matrix => cell
function cells = m2c(data)
  %datasize = size(data);  cells = mat2cell(data,ones(1,datasize(1)),ones(1,datasize(2)));
  cells = num2cell(data);
end

% Display the help and demo
function showDemo(majorVersion,minorVersion)
  fprintf('cprintf displays formatted text in the Command Window.\n\n');
  fprintf('Syntax: count = cprintf(style,format,...);  click <a href="matlab:help cprintf">here</a> for details.\n\n');
  url = 'http://UndocumentedMatlab.com/blog/cprintf/';
  fprintf(['Technical description: <a href="' url '">' url '</a>\n\n']);
  fprintf('Demo:\n\n');
  boldFlag = majorVersion>7 || (majorVersion==7 && minorVersion>=13);
  s = ['cprintf(''text'',    ''regular black text'');' 10 ...
       'cprintf(''hyper'',   ''followed %s'',''by'');' 10 ...
       'cprintf(''key'',     ''%d colored'',' num2str(4+boldFlag) ');' 10 ...
       'cprintf(''-comment'',''& underlined'');' 10 ...
       'cprintf(''err'',     ''elements:\n'');' 10 ...
       'cprintf(''cyan'',    ''cyan'');' 10 ...
       'cprintf(''_green'',  ''underlined green'');' 10 ...
       'cprintf(-[1,0,1],  ''underlined magenta'');' 10 ...
       'cprintf([1,0.5,0], ''and multi-\nline orange\n'');' 10];
   if boldFlag
       % In R2011b+ the internal bug that causes the need for an extra space
       % is apparently fixed, so we must insert the sparator spaces manually...
       % On the other hand, 2011b enables *bold* format
       s = [s 'cprintf(''*blue'',   ''and *bold* (R2011b+ only)\n'');' 10];
       s = strrep(s, ''')',' '')');
       s = strrep(s, ''',5)',' '',5)');
       s = strrep(s, '\n ','\n');
   end
   disp(s);
   eval(s);
end

%%%%%%%%%%%%%%%%%%%%%%%%%% TODO %%%%%%%%%%%%%%%%%%%%%%%%%
% - Fix: Remove leading space char (hidden underline '_')
% - Fix: Find workaround for multi-line quirks/limitations
% - Fix: Non-\n-terminated segments are displayed as black
% - Fix: Check whether the hyperlink fix for 7.1 is also needed on 7.2 etc.
% - Enh: Add font support
%%%%%%%%%%%%%%%%%%%%%%%%%% End %%%%%%%%%%%%%%%%%%%%%%%%%
% end of this internal function
