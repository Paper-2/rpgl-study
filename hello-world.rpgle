**free
// first real program. **free at the top = no more fixed
// columns, which is the whole reason i went with the
// modern syntax instead of the old c-spec style.

ctl-opt main(hello);
dcl-proc hello;

  dcl-s name varchar(44) inz('paper02');

  // dsply shows on the 5250 screen. ugly but fine for now
  dsply ('Hello, ' + %trim(name) + '!');

end-proc;
