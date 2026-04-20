USE [master]
 
sp_configure 'clr enabled', 1;
GO
RECONFIGURE WITH OVERRIDE
GO 

alter database master set trustworthy on

--EXEC dbo.sp_changedbowner @loginame = N'sa', @map = false
 
DROP FUNCTION [dbo].[pCrypto_IsLoaded]
GO
DROP PROCEDURE [dbo].[pCrypto_load]
GO
DROP PROCEDURE [dbo].[pCrypto_Unload]
GO
DROP FUNCTION [dbo].[pCrypto_Initial]
GO
DROP FUNCTION [dbo].[pCrypto_Enc]
GO
DROP FUNCTION [dbo].[pCrypto_Dec]
GO
DROP FUNCTION [dbo].[pCrypto_EncNum]
GO
DROP FUNCTION [dbo].[pCrypto_DecNum]
GO
DROP FUNCTION [dbo].[pCrypto_EncDate]
GO
DROP FUNCTION [dbo].[pCrypto_DecDate]
GO
DROP FUNCTION [dbo].[pCrypto_GetLastError]
GO
DROP FUNCTION [dbo].[pCrypto_SelfTest]
GO
DROP FUNCTION [dbo].[pCrypto_LibTest]
GO
DROP FUNCTION [dbo].[pCrypto_LibError]
GO
DROP ASSEMBLY [pCrypto]


CREATE ASSEMBLY [pCrypto]
FROM 'C:\privacydb\eoc\pCrypto.dll'
WITH PERMISSION_SET = UNSAFE
GO

CREATE PROCEDURE [dbo].[pCrypto_Load] @nMode [smallint] = 0
WITH EXECUTE AS CALLER
AS
EXTERNAL NAME [pCrypto].[Crypto].[Privacy_Load]
GO

CREATE FUNCTION [dbo].[pCrypto_IsLoaded]()
RETURNS [smallint] WITH EXECUTE AS CALLER
AS
EXTERNAL NAME [pCrypto].[Crypto].[Privacy_IsLoaded]
GO

CREATE PROCEDURE [dbo].[pCrypto_Unload]
WITH EXECUTE AS CALLER
AS
EXTERNAL NAME [pCrypto].[Crypto].[Privacy_Unload]
GO

CREATE FUNCTION [dbo].[pCrypto_SelfTest]()
RETURNS [nvarchar](max) WITH EXECUTE AS CALLER
AS
EXTERNAL NAME [pCrypto].[Crypto].[Privacy_SelfTest]
GO

CREATE FUNCTION [dbo].[pCrypto_LibError]()
RETURNS [nvarchar](max) WITH EXECUTE AS CALLER
AS
EXTERNAL NAME [pCrypto].[Crypto].Privacy_LibError
GO

CREATE FUNCTION [dbo].[pCrypto_LibTest]()
RETURNS [nvarchar](max) WITH EXECUTE AS CALLER
AS
EXTERNAL NAME [pCrypto].[Crypto].Privacy_LibTest
GO

CREATE FUNCTION [dbo].[pCrypto_Initial]()
RETURNS [smallint] WITH EXECUTE AS CALLER
AS
EXTERNAL NAME [pCrypto].[Crypto].[Privacy_Initial]
GO

CREATE FUNCTION [dbo].[pCrypto_Enc](@sAlias [nvarchar](40), @sPlainText [nvarchar](max), @sUserID [nvarchar](40))
RETURNS [nvarchar](max) WITH EXECUTE AS CALLER
AS
EXTERNAL NAME [pCrypto].[Crypto].[Privacy_Encrypt]
GO

CREATE FUNCTION [dbo].[pCrypto_Dec](@sAlias [nvarchar](40), @sCipherText [nvarchar](max), @sUserID [nvarchar](40), @nMasking [smallint])
RETURNS [nvarchar](max) WITH EXECUTE AS CALLER
AS
EXTERNAL NAME [pCrypto].[Crypto].[Privacy_Decrypt]
GO

CREATE FUNCTION [dbo].[pCrypto_EncNum]
(
    @PlainText numeric
)
returns nvarchar(MAX)
as 
begin
 return  master.dbo.pCrypto_Enc('normal', @PlainText, '');
end
GO

CREATE FUNCTION [dbo].[pCrypto_DecNum]
(
    @CipherText  nvarchar(MAX)
)
returns numeric
as 
begin
 return  CONVERT(numeric, master.dbo.pCrypto_Dec('normal', @CipherText , '', 0));
end
GO

CREATE FUNCTION [dbo].[pCrypto_EncDate]
(
    @PlainText datetime
)
returns nvarchar(MAX)
as 
begin
 return  master.dbo.pCrypto_Enc('normal', @PlainText, '');
end
GO

CREATE FUNCTION [dbo].[pCrypto_DecDate]
(
    @CipherText  nvarchar(MAX)
)
returns datetime
as 
begin
 return  CONVERT(datetime, master.dbo.pCrypto_Dec('normal', @CipherText , '', 0));
end
GO

CREATE FUNCTION [dbo].[pCrypto_GetLastError]()
RETURNS [nvarchar](max) WITH EXECUTE AS CALLER
AS
EXTERNAL NAME [pCrypto].[Crypto].[Privacy_GetLastError]
GO
--EXEC master.dbo.Crypto_Reg

SELECT master.dbo.pCrypto_IsLoaded()
SELECT master.dbo.pCrypto_Enc('normal', '1234561234567','')
SELECT master.dbo.pCrypto_Enc('pattern7', '1234561234567','')
SELECT master.dbo.pCrypto_Dec('normal', master.dbo.pCrypto_Enc('normal', '1234561234567',''),'',0)
SELECT master.dbo.pCrypto_Dec('pattern7', master.dbo.pCrypto_Enc('pattern7', '1234561234567',''),'',0)
SELECT master.dbo.pCrypto_enc('hash', '1234561234567','')
SELECT master.dbo.pCrypto_GetLastError()
SELECT master.dbo.pCrypto_SelfTest()
SELECT master.dbo.pCrypto_Initial()

--EXEC sp_procoption 'Crypto_Reg', 'startup', 'on'

GRANT EXECUTE ON master.dbo.pCrypto_Enc TO PUBLIC
GRANT EXECUTE ON master.dbo.pCrypto_Dec TO PUBLIC
GRANT EXECUTE ON master.dbo.pCrypto_EncNum TO PUBLIC
GRANT EXECUTE ON master.dbo.pCrypto_DecNum TO PUBLIC
GRANT EXECUTE ON master.dbo.pCrypto_EncDate TO PUBLIC
GRANT EXECUTE ON master.dbo.pCrypto_DecDate TO PUBLIC


