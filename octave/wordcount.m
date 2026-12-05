counts = containers.Map();

while ischar(line = fgetl(stdin))
  words = regexp(lower(line), "[a-z']+", "match");
  for k = 1:numel(words)
    word = words{k};
    if isKey(counts, word)
      counts(word) += 1;
    else
      counts(word) = 1;
    endif
  endfor
endwhile

% The keys of a containers.Map always come back sorted
for word = keys(counts)
  printf("%s %d\n", word{1}, counts(word{1}));
endfor
