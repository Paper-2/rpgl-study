**free
// subprocedures are just functions. dcl-pi is the parameter
// list, const means the caller's variable can't get mutated
// inside, which feels backwards until it doesn't

ctl-opt main(program) dftactgrp(*no);

dcl-proc program;

  dcl-s total packed(11:2);

  total = addTax(100: 0.06);
  dsply ('Total with tax: $' + %char(total));

end-proc;


dcl-proc addTax;

  dcl-pi *n packed(11:2);
    amount  packed(11:2) const;
    taxRate zoned(5:4)   const;
  end-pi;

  // zoned(5:4) on the rate took a second pass. 0.06 only
  // needs 2 decimal positions, 4 leaves room for rates
  // like 0.0625
  return amount + (amount * taxRate);

end-proc;
