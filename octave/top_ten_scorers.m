names = {};
teams = {};
ppg = [];

while ischar(line = fgetl(stdin))
  fields = strsplit(line, ",");
  games = str2double(fields{3});
  if games >= 15
    names{end+1} = fields{2};
    teams{end+1} = fields{1};
    ppg(end+1) = str2double(fields{4}) / games;
  endif
endwhile

[~, order] = sort(ppg, "descend");
for k = order(1:min(10, end))
  printf("%-22s%-4s%8.2f\n", names{k}, teams{k}, ppg(k));
endfor
