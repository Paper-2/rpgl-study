**free
// json-reader.rpgle
// wanted to know if rpgle can read json without me writing
// a parser by hand. answer: data-into does the work, BUT it
// needs a parser program, and there is no magic built-in one
// (my first draft pointed %parser at a name that doesn't exist).
// the standard is YAJLINTO from scott klement's yajl library:
//   https://www.scottklement.com/yajl/
// yajl is free, one savf install. if it lands somewhere other
// than library YAJL, change the %parser path below.
// the yajl library also has to be on the library list or
// the parse fails.

ctl-opt main(demo);

// what we're parsing into. fields have to match the json keys
// (see case=convert below, that one cost me an evening)
dcl-ds member qualified;
  name   varchar(46);
  acctNo packed(10:0);
  active ind;
end-ds;

// templates + dim() for the array version
dcl-ds rate_t qualified template;
  term int(5);
  apr  zoned(5:2);
end-ds;

dcl-ds rateList qualified;
  num_rates int(10);
  rates likeds(rate_t) dim(10);
end-ds;

dcl-s rawJson  varchar(1000);
dcl-s rateJson varchar(1000);

dcl-proc demo;

  dcl-s i int(10);

  rawJson = '{"name":"Alex Doe","acctNo":100200,"active":true}';

  // options notes to self:
  //   doc=string   means the json is in this variable,
  //                not a file out on the IFS
  //   case=convert is the one that got me. json keys came in
  //                lowercase, rpgle matches fields uppercase,
  //                so without it everything reads back as zeros
  //                and you sit there blaming the parser
  data-into member
            %data(rawJson: 'doc=string case=convert')
            %parser('YAJL/YAJLINTO');

  dsply ('name: ' + member.name);
  dsply ('acct: ' + %char(member.acctNo));

  if member.active;
    dsply 'active account';
  else;
    dsply 'inactive';
  endif;


  // arrays: data-into fills in num_rates itself, you just tell it
  // the prefix (countprefix=num_). the json can't send it.
  // feels awkward compared to other languages but it works
  rateJson = '{"rates":'
           + '[{"term":12,"apr":4.9},'
           +  '{"term":36,"apr":5.4}]}';

  data-into rateList
            %data(rateJson: 'doc=string case=convert countprefix=num_')
            %parser('YAJL/YAJLINTO');

  for i = 1 to rateList.num_rates;
    dsply ('term ' + %char(rateList.rates(i).term)
         + 'mo @ ' + %char(rateList.rates(i).apr) + '%');
  endfor;

end-proc;
