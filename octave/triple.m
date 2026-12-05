% Find all Pythagorean triples with sides up to 40 without writing a loop:
% build every (a, b, c) combination at once, then keep the ones that work

[a, b, c] = ndgrid(1:40);
found = a < b & b < c & a.^2 + b.^2 == c.^2;
printf("%d, %d, %d\n", [a(found) b(found) c(found)]');
