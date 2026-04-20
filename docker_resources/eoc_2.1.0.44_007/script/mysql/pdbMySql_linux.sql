
show variables like 'have_dynamic_loading';

show variables like 'plugin_dir';

drop function if exists TestMsgByMySQL;
drop function if exists GetMsgByMySQL;
drop function if exists InitByMySQL;
drop function if exists EncryptByMySQL;
drop function if exists DecryptByMySQL;
drop function if exists GetSysStatusByMySQL;
drop function if exists WriteDataToFileByMySQL;

delete from mysql.func where name='TestMsgByMySQL' and dl ='libpdbMySql.so';
delete from mysql.func where name='InitByMySQL' and dl ='libpdbMySql.so';
delete from mysql.func where name='GetMsgByMySQL' and dl ='libpdbMySql.so';
delete from mysql.func where name='EncryptByMySQL' and dl ='libpdbMySql.so';
delete from mysql.func where name='DecryptByMySQL' and dl ='libpdbMySql.so';
delete from mysql.func where name='GetSysStatusByMySQL' and dl ='libpdbMySql.so';
delete from mysql.func where name='WriteDataToFileByMySQL' and dl ='libpdbMySql.so';

create function TestMsgByMySQL returns string soname "libpdbMySql.so";
create function InitByMySQL returns integer soname "libpdbMySql.so";
create function GetMsgByMySQL returns string soname "libpdbMySql.so";
create function EncryptByMySQL returns string soname "libpdbMySql.so";
create function DecryptByMySQL returns string soname "libpdbMySql.so";

delimiter //
drop function if exists Test //
create function Test(strPlainText text)
	returns text
READS SQL DATA
begin
	declare sOutput text;
	set sOutput = TestMsgByMySQL(strPlainText);
	return sOutput;
end
//

delimiter //
drop function if exists Initial //
create function Initial()
	returns integer
READS SQL DATA
begin
	declare nRes integer;
	set nRes = InitByMySQL();
	return nRes;
end
//

delimiter //
drop function if exists pdbError //
create function pdbError()
	returns text
deterministic
begin
	declare sOutput text;
	set sOutput = GetMsgByMySQL();
	return sOutput;
end
//

delimiter //
drop function if exists pdbEnc //
create function pdbEnc(strPolicy varchar(255), strPlainText text, strUser varchar(255))
	returns text
deterministic
begin
	declare sOutput text;
	set sOutput = EncryptByMySQL(strPolicy, strPlainText, strUser);
	if strPlainText is null then
		set sOutput = NULL;
	end if;
	return sOutput;
end
//

delimiter //
drop function if exists pdbDec //
create function pdbDec(strPolicy varchar(255), strPlainText text, strUser varchar(255), nMasking integer)
	returns text
deterministic
begin
	declare sOutput text;
	set sOutput = DecryptByMySQL(strPolicy, strPlainText, strUser, nMasking);
	if strPlainText is null then
		set sOutput = NULL;
	end if;
	return sOutput;
end
//

delimiter ;

select Initial();

select pdbEnc('normal', 'test', '');

select pdbDec('normal',pdbEnc('normal','test',''),'',0);

select pdbEnc('no', 'test',  '');

select pdbError();

