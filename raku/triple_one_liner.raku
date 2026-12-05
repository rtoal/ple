.join(', ').say for (1..40 X 1..40 X 1..40).grep: -> ($a, $b, $c) { $a < $b < $c and $a² + $b² == $c² };
