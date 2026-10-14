**free
// first real program. **free at the top = no more fixed
// columns, which is the whole reason i went with the
// modern syntax instead of the old c-spec style.

ctl-opt main(hello);
dcl-proc hello;

  dcl-s name varchar(50) inz('paper02');

  // dsply dumps to the job log. ugly but fine for now
  dsply ('Hello, ' + %trim(name) + '!');

  // *inlr = on just tells the cycle we're done. shows up
  // in every old example so i keep writing it
  *inlr = *on;

end-proc;
