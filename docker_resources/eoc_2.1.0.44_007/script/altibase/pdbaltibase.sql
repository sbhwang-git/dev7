  /** Create user */
-- create user pdb_acct identified by pdb_acct;

/** All privileges */
-- grant all privileges to pdb_acct;

DROP LIBRARY LIBPDBAB;
/

DROP FUNCTION Pdbinit;
DROP FUNCTION Pdbenc;
DROP FUNCTION Pdbdec;
DROP FUNCTION PdbEncrypt;
DROP FUNCTION PdbDecrypt;
DROP FUNCTION TestEx;
DROP FUNCTION Test;
DROP FUNCTION TestFuncEx;
DROP FUNCTION libtest;
DROP FUNCTION GetMsgError;
DROP FUNCTION pdberror;
/

CREATE OR REPLACE LIBRARY libpdbab AS 'libpdbab.so';
/

create or replace function PdbInit()
return integer
as
language c
library libpdbab
name "InitByAltibase";
/


create or replace function PdbEncrypt( sPolicy in varchar(30), sPlainText in varchar(255), sUser in varchar(30), pBuffer out varchar(255) ) 
return varchar(255)
as
language c
library libpdbab
name "EncryptByAltibase"
parameters( sPolicy, sPolicy LENGTH, sPlainText, sPlainText LENGTH, sUser, sUser LENGTH, pBuffer );
/

create or replace function PdbEnc( sPolicy in varchar(30), sPlainText in varchar(255), sUser in varchar(30) ) return varchar(255)
as
pBuffer varchar(255);
Begin
    return  PdbEncrypt(sPolicy, sPlainText, sUser, pBuffer);
End;
/

create or replace function PdbDecrypt( sPolicy in varchar(30), sCipherText in varchar(255), sUser in varchar(30), nMask in integer, pBuffer out varchar(255) ) 
return varchar(255)
as
language c
library libpdbab
name "DecryptByAltibase"
parameters( sPolicy, sPolicy LENGTH, sCipherText, sCipherText LENGTH, sUser, sUser LENGTH , nMask , pBuffer );
/

create or replace function PdbDec( sPolicy in varchar(30), sPlainText in varchar(255), sUser in varchar(30), nMask in integer) return varchar(255)
as
pBuffer varchar(255);
Begin
    return  PdbDecrypt(sPolicy, sPlainText, sUser, nMask, pBuffer);
End;
/

create or replace function TestEx( sTestText in varchar(30), sResult out varchar(255)) 
return varchar(255)
as
language c
library libpdbab
name "TestByAltibase"
parameters( sTestText, sTestText LENGTH, sResult);
/


create or replace function Test( sTestText in varchar(30))  return varchar(255)
as
sResult varchar(255);
Begin
    return TestEx(sTestText, sResult);
End;
/

create or replace function TestFuncEx( sResult out varchar(255)) 
return varchar(255)
as
language c
library libpdbab
name "TestFuncByAltibase"
parameters( sResult);
/


create or replace function libtest() return varchar(255)
as
sResult varchar(255);
begin
    return TestFuncEx(sResult);
end;
/


create or replace function GetMsgError( sResult out varchar(255)) 
return varchar(255)
as
language c
library libpdbab
name "GetMsgByAltibase"
parameters( sResult);
/

create or replace function pdberror() return varchar(255)
as
sResult varchar(255);
begin
    return GetMsgError(sResult);
end;
/

/** Grant */
grant execute on pdbinit to public;
grant execute on pdbenc to public;
grant execute on pdbdec to public;
grant execute on pdberror to public;

/** Synonym */
create public synonym pdbinit for pdb_acct.pdbinit;
create public synonym pdbenc for pdb_acct.pdbenc;
create public synonym pdbdec for pdb_acct.pdbdec;
create public synonym pdberror for pdb_acct.pdberror; 


--select pdbInit() from dual;
--select pdberror()
--select libtest()
--select pdbEnc('normal','123123123123','') from dual;
--select pdbEnc('normal','C¡¾U,'') from dual;
--select pdbDec('normal', pdbEnc('normal','123123123123',''), '', 0)  from dual;


