**free
// packed vs zoned took me a day:
// packed  = 2 digits per byte-ish, the one you actually want
// zoned   = 1 digit per byte, mostly shows up in old files

ctl-opt main(demoTypes);

// data structures. qualified means i write customer.name
// instead of bare name, keeps collisions out of the way
dcl-ds customer qualified;
  id     int(10);
  name   varchar(50);
  active ind;
end-ds;

dcl-proc demoTypes;

  dcl-s qty      packed(7:0) inz(42);
  dcl-s price    packed(9:2) inz(19.99);
  dcl-s zipCode  zoned(5:0)  inz(49546);
  dcl-s memo     varchar(100) inz('notes go here');
  dcl-s today    date        inz(d'2026-10-24');
  dcl-s now      timestamp   inz(*sys);

  // %char on everything or dsply won't take the numerics
  dsply ('qty=' + %char(qty) + ' price=$' + %char(price));
  dsply ('zip=' + %char(zipCode));
  dsply ('memo uses ' + %char(%len(memo)) + ' chars');
  dsply ('date=' + %char(today));

  *inlr = *on;

end-proc;
