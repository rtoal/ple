% The times when the hour and minute hands overlap, computed all at once
t = floor((43200 * (0:10) + 21600) / 11);
h = floor(t / 3600);
h(h == 0) = 12;
m = mod(floor(t / 60), 60);
s = mod(t, 60);
printf("%02d:%02d:%02d\n", [h; m; s]);
