**free
// three ways to loop. for is the one i keep reaching for,
// dow reads like while, dou is do-until

ctl-opt main(demoLoops);
dcl-proc demoLoops;

  dcl-s i int(10);
  dcl-s sum int(10) inz(0);

  // += works, no complaints so far
  for i = 1 to 10;
    sum += i;
  endfor;
  dsply ('Sum 1..10 = ' + %char(sum));

  i = 5;
  dow i > 0;
    dsply ('Countdown: ' + %char(i));
    i -= 1;
  enddo;

  i = 1;
  dou i > 3;
    dsply ('Count up: ' + %char(i));
    i += 1;
  enddo;

  if sum > 50;
    dsply 'Large total';
  elseif sum > 10;
    dsply 'Medium total';
  else;
    dsply 'Small total';
  endif;

end-proc;
