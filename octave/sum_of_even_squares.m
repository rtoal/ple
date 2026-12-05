% Logical indexing picks out the even elements, .^ squares each one
sum_of_even_squares = @(a) sum(a(mod(a, 2) == 0) .^ 2);

assert(sum_of_even_squares([]), 0);
assert(sum_of_even_squares([1]), 0);
assert(sum_of_even_squares([1 2]), 4);
assert(sum_of_even_squares([1 2 3]), 4);
assert(sum_of_even_squares([1 2 3 4]), 20);
