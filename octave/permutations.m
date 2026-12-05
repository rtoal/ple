1; % Tells Octave this is a script file, not a function file

% Octave passes arrays by value, so the function returns the updated array
function a = print_permutations(a, n)
  if n <= 1
    printf("%s\n", strjoin(a, "\t"));
  else
    for i = 1:n-1
      a = print_permutations(a, n - 1);
      if mod(n, 2) == 0
        j = i;
      else
        j = 1;
      endif
      a([j n]) = a([n j]);
    endfor
    a = print_permutations(a, n - 1);
  endif
endfunction

words = argv();
print_permutations(words', numel(words));
