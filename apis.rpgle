**free
// calling system stuff without leaving rpgle.
// QCMDEXC runs a command string like i typed it on a
// green screen command line.

ctl-opt main(demoApi);

// extpgm prototype = "this program already exists out there"
dcl-pr qcmdexc extpgm('QCMDEXC');
  cmd    char(32767)   const options(*varsize);
  cmdlen packed(15:5)  const;
end-pr;

dcl-proc demoApi;

  dcl-s cmd varchar(100);

  // %len(cmd) because qcmdexc wants the length passed in
  // separately. varchar tracks its own length, so that
  // stays sane
  cmd = 'SNDMSG MSG(''Hello from RPGLE + API'') TOUSR(LIZARDOE)';
  qcmdexc(cmd: %len(cmd));

  dsply 'Command submitted through QCMDEXC';

end-proc;
