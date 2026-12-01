# RPGLE Notes

Things I'm picking up on IBM i.

## Topics Covered

- free-format syntax (**free)
- data types: packed, zoned, varchar, date, timestamp
- dcl-s standalone fields vs dcl-ds data structures
- control flow: if/else, dow, dou, for
- dsply for quick debug output
- subprocedures: dcl-proc, dcl-pi, return
- embedded sql (exec sql) in sqlrpgle
- calling system apis (QCMDEXC)
- parsing json: data-into + a real parser (yajlinto from yajl)
- built-in functions: %trim %scan %subst %dec %diff
- error handling: monitor / on-error
- arrays + ds arrays: dim(), %elem, sorta

## Examples

| file | what it shows |
|---|---|
| hello-world.rpgle | basic program + dsply |
| data-types.rpgle | packed/zoned/varchar/date demo |
| loops.rpgle | for / dow / if-elseif |
| subproc.rpgle | defining + calling a subprocedure |
| sql-fetch.sqlrpgle | embedded SQL SELECT into vars |
| apis.rpgle | QCMDEXC program call prototype |
| json-reader.rpgle | data-into, json object + array |
| bifs.rpgle | %trim/%scan/%subst/%dec/%diff |
| errors.rpgle | monitor + on-error |
| arrays.rpgle | dim(), %elem, sorta, likeds array |

## running this stuff

on the ibm i itself:
- plain .rpgle → `CRTBNDRPG PGM(MYLIB/HELLO) SRCFILE(MYLIB/QRPGLESRC) SRCMBR(HELLO)`
- .sqlrpgle → `CRTSQLRPGI`, because the sql has to precompile before the rpg compiler sees it. learned that from a compile error

from my laptop:
- vscode + the Code for IBM i extension. connects over ssh, edit source members straight on the box, compile with ctrl+e, errors show inline
- practicing against pub400.com since i don't own an ibm i. free account on a real machine

## Next Up

- file I/O with externally-described files
- display files (DSPF) / interactive screens
- service programs and modules
