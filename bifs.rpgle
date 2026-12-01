**free
// %BIFs: the built-in functions do all the string/number
// plumbing. these are the ones i reach for so far

ctl-opt main(demoBifs);
dcl-proc demoBifs;

  dcl-s raw    varchar(50) inz('  lizardoe  ');
  dcl-s amtTxt char(10)    inz('123.45');
  dcl-s amt    packed(9:2);
  dcl-s start  date inz(d'2026-10-15');
  dcl-s days   int(10);

  // %trim kills both sides. %triml/%trimr exist too
  // note: dsply caps out at 52 chars, so no label on this one
  dsply %trim(raw);

  // %scan returns position or 0
  dsply ('i at pos ' + %char(%scan('z': %trim(raw))));

  // %subst is 1-based. trips me up every time after python
  dsply %subst(%trim(raw): 1: 6);

  // string to packed without a MOVE in sight
  amt = %dec(amtTxt: 9: 2);
  dsply ('amt as packed: ' + %char(amt));

  // %diff does date math, but you name the unit
  days = %diff(%date(): start: *days);
  dsply ('days since oct 15: ' + %char(days));

  *inlr = *on;

end-proc;
