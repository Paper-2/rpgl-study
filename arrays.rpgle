**free
// arrays and ds arrays. dim() declares the size,
// %elem asks for it back later

ctl-opt main(demoArr);
dcl-proc demoArr;

  dcl-s scores int(5) dim(5);
  dcl-s i      int(10);
  dcl-s top    int(5);

  dcl-ds sale_t qualified template;
    item   varchar(20);
    amount packed(9:2);
  end-ds;

  // likeds = array of structs, basically
  dcl-ds sales likeds(sale_t) dim(3);

  for i = 1 to %elem(scores);
    scores(i) = i * 10 + (i - 3);
  endfor;
  dsply ('first score: ' + %char(scores(1)));

  // sorta sorts the array, ascending for numerics.
  // so the biggest one is sitting at the end now
  sorta scores;
  top = scores(%elem(scores));
  dsply ('highest: ' + %char(top));

  sales(1).item = 'checking fee';
  sales(1).amount = 12.50;

  dsply (sales(1).item + ': $' + %char(sales(1).amount));

  *inlr = *on;

end-proc;
