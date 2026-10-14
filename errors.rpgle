**free
// monitor/on-error: rpgle's try/catch. the numeric status
// codes tell you what blew up. 00102 = divide by zero

ctl-opt main(demoErr);
dcl-proc demoErr;

  dcl-s a      int(10) inz(10);
  dcl-s b      int(10) inz(0);
  dcl-s result int(10);

  monitor;
    result = a / b;
    dsply ('result ' + %char(result));
  on-error 102;
    dsply 'div by zero caught';
  on-error;
    dsply 'some other error i did not plan for';
  endmon;

  // program keeps running after on-error handles it.
  // not how i expected it to behave at first
  dsply 'still alive after the error';

  *inlr = *on;

end-proc;
