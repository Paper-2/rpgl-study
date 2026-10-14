**free
// exec sql in the middle of rpgle still feels illegal.
// compiles with CRTSQLRPGI, not the normal CRTBNDRPG,
// because the sql precompiler has to run first.
// (assumes the sample EMPLOYEE table exists)

ctl-opt main(fetchEmp);
dcl-proc fetchEmp;

  dcl-s empNum  char(6)   inz('000010');
  dcl-s empName varchar(50);
  dcl-s salary  packed(9:2);

  // :var marks host variables inside the sql
  exec sql
    select name, salary
      into :empName, :salary
      from employee
     where empno = :empNum;

  // sqlcode 0 = row came back. learned to check this after
  // a blank dsply had me debugging the select instead
  if sqlcode = 0;
    dsply (empName + ' earns $' + %char(salary));
  else;
    dsply ('SQL error: ' + %char(sqlcode));
  endif;

  *inlr = *on;

end-proc;
