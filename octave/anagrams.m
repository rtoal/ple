1; % Tells Octave this is a script file, not a function file

function a = generate_permutations(a, n)
  if n <= 1
    disp(a);
  else
    for i = 1:n-1
      a = generate_permutations(a, n - 1);
      if mod(n, 2) == 0
        j = i;
      else
        j = 1;
      endif
      a([j n]) = a([n j]);
    endfor
    a = generate_permutations(a, n - 1);
  endif
endfunction

args = argv();
if numel(args) != 1
  fprintf(stderr, "Exactly one argument is required\n");
  exit(1);
endif
generate_permutations(args{1}, length(args{1}));
