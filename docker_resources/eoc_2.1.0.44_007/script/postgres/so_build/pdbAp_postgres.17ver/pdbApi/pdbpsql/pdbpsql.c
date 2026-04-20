#include "/usr/pgsql-17/include/server/postgres.h"
//#include "utils/geo_decls.h"
#include "/usr/pgsql-17/include/server/utils/geo_decls.h"
#include "/usr/pgsql-17/include/server/varatt.h"
#include "pdb.h"
/*
#include "../pdbApiComm.h"
*/

#ifdef _MSC_VER
#include <windows.h>
#else
#include <pthread.h>
#include <errno.h>
#include <dlfcn.h>
#include <unistd.h>
#endif

#ifdef PG_MODULE_MAGIC
PG_MODULE_MAGIC;
#endif



#ifdef _MSC_VER
CRITICAL_SECTION _tLock_API;
#else
pthread_mutex_t _tLock_API;
#endif

#ifdef _MSC_VER
void _API_InitLock()
{
	::InitializeCriticalSection(&_tLock_API);
}

void _API_DestroyLock()
{
	::DeleteCriticalSection(&_tLock_API);
}

void _API_EnterLock()
{
	::EnterCriticalSection(&_tLock_API);
}

void _API_LeaveLock()
{
	::LeaveCriticalSection(&_tLock_API);
}
#else
void _API_InitLock()
{
	pthread_mutex_init(&_tLock_API, 0);
}

void _API_DestroyLock()
{
	pthread_mutex_destroy(&_tLock_API);
}

void _API_EnterLock()
{
	pthread_mutex_lock(&_tLock_API);
}

void _API_LeaveLock()
{
	pthread_mutex_unlock(&_tLock_API);
}
#endif



struct TBufferInfo
{
	char* pPtr;
	size_t nSize;
};
Internal_TList* _pBufferInfoList	= NULL;

void Internal_TList_Add(Internal_TList* pList, void* pKey, void* pData, unsigned int nFlag);
void Internal_TList_Clear(Internal_TList* pList);

#ifdef _MSC_VER
DWORD _nThreadKey;
#else
pthread_key_t _pThreadKey;
#endif

#ifndef INIT_BUF_SIZE_API
#define INIT_BUF_SIZE_API		8192
#endif

char* _GetThreadBuffer(size_t nBufferSize)
{
	struct TBufferInfo* pBufferInfo				= NULL;
	
#ifdef _MSC_VER
	pBufferInfo									= (struct TBufferInfo*)TlsGetValue(_nThreadKey);
#else
	pBufferInfo									= (struct TBufferInfo*)pthread_getspecific(_pThreadKey);
#endif
	if(!pBufferInfo || !pBufferInfo->pPtr || pBufferInfo->nSize < (nBufferSize + 1))
	{
		if(!pBufferInfo)
		{
			pBufferInfo							= (struct TBufferInfo*)malloc(sizeof(struct TBufferInfo));
			pBufferInfo->pPtr					= NULL;
			pBufferInfo->nSize					= 0;
			
#ifdef _MSC_VER
			TlsSetValue(_nThreadKey, (void*)pBufferInfo);
#else
			pthread_setspecific(_pThreadKey, (void*)pBufferInfo);
#endif

			_API_EnterLock();
			Internal_TList_Add(_pBufferInfoList, (void*)pBufferInfo, NULL, 0);
			_API_LeaveLock();
		}

		pBufferInfo->nSize						= nBufferSize + 1;
		pBufferInfo->pPtr						= (char*)realloc(pBufferInfo->pPtr, pBufferInfo->nSize);
	}
	
	return	pBufferInfo->pPtr;
}



typedef long (*Proc_InitialCrypto)();
typedef void (*Proc_SetEocHome)(char* pEocHome);
typedef char* (*Proc_GetErrMsgEx)();
typedef char* (*Proc_EncryptEx)(char* pszPolicyName, unsigned char* pPlainText, char* pszUserID);
typedef char* (*Proc_DecryptEx)(char* pszPolicyName, unsigned char* pPlainText, char* pszUserID, int nMasking);

#define DECLARE_XDSP_CPP(name) static Proc_##name name = NULL

DECLARE_XDSP_CPP(InitialCrypto);
DECLARE_XDSP_CPP(SetEocHome);
DECLARE_XDSP_CPP(GetErrMsgEx);
DECLARE_XDSP_CPP(EncryptEx);
DECLARE_XDSP_CPP(DecryptEx);

#ifdef _MSC_VER
#define GETPROCADDRESS_XDSP(name) { if(!(name = (Proc_##name)GetProcAddress(hDllModule, #name))) nGetProcAddress = 0; }
#else
#define GETPROCADDRESS_XDSP(name) { name = (Proc_##name)dlsym(hDllModule, #name); if((pError = dlerror()) != NULL) nGetProcAddress = 0; }
#endif

#ifdef _MSC_VER
HMODULE _hDllModule       = NULL; 
#else
void* _hDllModule         = NULL;
#endif


char _sMsg[1024]          = {0,};



void _PG_init()
{
	int nGetProcAddress   = 1;
	
#ifdef _MSC_VER

	int nError            = 0;
	LPVOID lpMsgBuf       = 0;
	HMODULE hDllModule    = LoadLibrary("pdbo.Crypto.dll");
	if(!hDllModule)
	{
		nError            = WSAGetLastError();
		FormatMessage(FORMAT_MESSAGE_ALLOCATE_BUFFER | FORMAT_MESSAGE_FROM_SYSTEM,
			NULL, nError, MAKELANGID(LANG_NEUTRAL, SUBLANG_DEFAULT), (LPTSTR)&lpMsgBuf, 0, NULL);
		sprintf(_sMsg, "Can not load libpdbo.Crypto.so: %s", (char*)lpMsgBuf);
		LocalFree(lpMsgBuf);

		return;
	}
	
#else

	void* hDllModule      = NULL;
	char* pError          = NULL;

#ifdef __hpux
	hDllModule            = dlopen("libpdbo.Crypto.sl", RTLD_LAZY);
	if(!hDllModule)
		pError            = dlerror();
#endif
	if(!hDllModule)
	{
		hDllModule        = dlopen("libpdbo.Crypto.so", RTLD_LAZY);
		if(!hDllModule)
		{
			pError        = dlerror();
#ifdef __hpux
			sprintf(_sMsg, "Can not load libpdbo.Crypto.sl(or .so): %s\n", pError ? pError : "");
#else
			sprintf(_sMsg, "Can not load libpdbo.Crypto.so: %s\n", pError ? pError : "");
#endif
			return;
		}
	}
	
#endif

	GETPROCADDRESS_XDSP(InitialCrypto);
	GETPROCADDRESS_XDSP(SetEocHome);
	GETPROCADDRESS_XDSP(GetErrMsgEx);
	GETPROCADDRESS_XDSP(EncryptEx);
	GETPROCADDRESS_XDSP(DecryptEx);

     if(!nGetProcAddress)
		return;

	_hDllModule           = hDllModule;

	char sPath[1024]      = {0,};	
	size_t nPathLen       = 0;
#ifdef _MSC_VER
	::GetCurrentDirectory(sizeof(sPath)/sizeof(sPath[0]), sPath);
#else
	// getcwd(sPath, sizeof(sPath)/sizeof(sPath[0]));
	strcpy(sPath, getenv("PDB_EOC_HOME"));
#endif
	nPathLen              = strlen(sPath);
	// if(sPath[nPathLen - 1] == '/')
	// {
	// 	sPath[nPathLen - 1] = 0;
	// 	nPathLen--;
	// }
	// sprintf(&sPath[nPathLen], "/Eoc");
	SetEocHome(sPath);

	/*SetEocHome("/home/postgres/eoc");*/
	InitialCrypto();
	
	_API_InitLock();
	
	_pBufferInfoList      = (Internal_TList*)malloc(sizeof(Internal_TList));
	Internal_TList_Init(_pBufferInfoList);
	
#ifdef _MSC_VER
	_nThreadKey           = TlsAlloc();
#else
	pthread_key_create(&_pThreadKey, NULL);
#endif

}

void _PG_fini()
{
	Internal_TNodeInfo* pNode       = NULL;
	struct TBufferInfo* pBufferInfo	= NULL;
	
	
	if(_hDllModule)
	{
#ifdef _MSC_VER
		FreeLibrary(_hDllModule);
#else
		dlclose(_hDllModule);
#endif

		_hDllModule       = NULL;
	
		
		_API_EnterLock();
		
		if(_pBufferInfoList)
		{
			pNode 		= _pBufferInfoList->m_pFirstNode;
			while(pNode)
			{
				pBufferInfo = (struct TBufferInfo*)pNode->pPtr;
				
				if(pBufferInfo->pPtr)
					free((void*)pBufferInfo->pPtr);
				free((void*)pBufferInfo);
					
				pNode = pNode->pNext;
			}
			
			Internal_TList_Clear(_pBufferInfoList);
			
			free((void*)_pBufferInfoList);
			_pBufferInfoList		= NULL;
		}
		
		_API_LeaveLock();

		_API_DestroyLock();
	}
}

PG_FUNCTION_INFO_V1(Enc);
Datum Enc(PG_FUNCTION_ARGS)
{
	*_sMsg                      = 0;
	
	if(PG_ARGISNULL(0) || PG_ARGISNULL(1))
		PG_RETURN_NULL();
		
	char sPolicy[256];
	text* pPolicy               = (text*)PG_GETARG_TEXT_P(0);
	int nPolicyLen              = VARSIZE(pPolicy) - VARHDRSZ;
	memcpy(sPolicy, VARDATA(pPolicy), nPolicyLen);
	sPolicy[nPolicyLen]         = 0;
	
	text* pPlain                = (text*)PG_GETARG_TEXT_P(1);
	int32 nPlainLen             = VARSIZE(pPlain) - VARHDRSZ;
	
	char* pBuffer               = _GetThreadBuffer(nPlainLen + 256);
	memcpy(pBuffer, VARDATA(pPlain), nPlainLen);
	pBuffer[nPlainLen]          = 0;

	char sUserID[256]           = {0,};

	if(PG_ARGISNULL(2))
	{
		strcpy(sUserID, "");
	}
	else
	{
		text* pUserID = (text*)PG_GETARG_TEXT_P(2);
		int nUserIDLen              = VARSIZE(pUserID) - VARHDRSZ;
		memcpy(sUserID, VARDATA(pUserID), nUserIDLen);
		sUserID[nUserIDLen]	       = 0;
	}
	pBuffer = (char*)EncryptEx(sPolicy, (unsigned char*)pBuffer, sUserID);
	
	
//	pBuffer                     = (char*)EncryptEx(sPolicy, (unsigned char*)pBuffer, sUserID);
	if(!pBuffer)
		PG_RETURN_NULL();
		
	int32 nResultSize           = (int32)strlen(pBuffer);
	text* pResult               = (text*)palloc(VARHDRSZ + nResultSize);
	SET_VARSIZE(pResult, (VARHDRSZ + nResultSize));
	memcpy(VARDATA(pResult), pBuffer, nResultSize);

	/*char sTest[256] = {0,};
	sprintf(sTest, "abcde: %s [%d] %s[%d]", sPolicy, nPlainLen, pBuffer, nResultSize);
	int32 nResultSize2           = (int32)strlen(sTest);
	text* pResult               = (text*)palloc(VARHDRSZ + nResultSize2);
	SET_VARSIZE(pResult, (VARHDRSZ + nResultSize2));
	memcpy(VARDATA(pResult), sTest, nResultSize2);*/
	
	free(pBuffer);
	pBuffer = NULL;

	PG_RETURN_TEXT_P(pResult);
}

PG_FUNCTION_INFO_V1(Dec);
Datum Dec(PG_FUNCTION_ARGS)
{
	*_sMsg                      = 0;
	
	if(PG_ARGISNULL(0) || PG_ARGISNULL(1) || PG_ARGISNULL(3))
		PG_RETURN_NULL();
		
	char sPolicy[256];
	text* pPolicy               = (text*)PG_GETARG_TEXT_P(0);
	int nPolicyLen              = VARSIZE(pPolicy) - VARHDRSZ;
	memcpy(sPolicy, VARDATA(pPolicy), nPolicyLen);
	sPolicy[nPolicyLen]         = 0;
	
	text* pCipher               = (text*)PG_GETARG_TEXT_P(1);
	int32 nCipherLen            = VARSIZE(pCipher) - VARHDRSZ;
	
	char* pBuffer               = _GetThreadBuffer(nCipherLen + 256);
	memcpy(pBuffer, VARDATA(pCipher), nCipherLen);
	pBuffer[nCipherLen]         = 0;
	
	char sUserID[256]           = {0,};

	if(PG_ARGISNULL(2))
	{
		strcpy(sUserID, "");
	}
	else
	{
		text* pUserID = (text*)PG_GETARG_TEXT_P(2);
		int nUserIDLen = VARSIZE(pUserID) - VARHDRSZ;
		memcpy(sUserID, VARDATA(pUserID), nUserIDLen);
		sUserID[nUserIDLen] = 0;
	}
	
	int32 nMask                 = PG_GETARG_INT32(3);
	
	pBuffer                     = (char*)DecryptEx(sPolicy, (unsigned char*)pBuffer, sUserID, nMask);
	if(!pBuffer)
		PG_RETURN_NULL();
		
	int32 nResultSize           = (int32)strlen(pBuffer);
	text* pResult               = (text*)palloc(VARHDRSZ + nResultSize);
	SET_VARSIZE(pResult, (VARHDRSZ + nResultSize));
	memcpy(VARDATA(pResult), pBuffer, nResultSize);
	
	free(pBuffer);
	pBuffer = NULL;

	PG_RETURN_TEXT_P(pResult);
}

PG_FUNCTION_INFO_V1(Error);
Datum Error(PG_FUNCTION_ARGS)
{
	char* pError                = _sMsg;
	if(*pError == 0)
		pError                  = GetErrMsgEx();
	int32 nErrorSize            = (int32)strlen(pError);
	
	text* pResult               = (text*)palloc(VARHDRSZ + nErrorSize);
	SET_VARSIZE(pResult, (VARHDRSZ + nErrorSize));
	memcpy(VARDATA(pResult), pError, nErrorSize);
	
	PG_RETURN_TEXT_P(pResult);
}

PG_FUNCTION_INFO_V1(GetCWD);
Datum GetCWD(PG_FUNCTION_ARGS)
{
	char sPath[1024]            = {0,};
	
#ifdef _MSC_VER
	::GetCurrentDirectory(sizeof(sPath)/sizeof(sPath[0]), sPath);
#else
	// getcwd(sPath, sizeof(sPath)/sizeof(sPath[0]));
	strcpy(sPath, getenv("PDB_EOC_HOME"));
#endif

	int32 nPathLen              = (int32)strlen(sPath);
	
	text* pResult               = (text*)palloc(VARHDRSZ + nPathLen);
	SET_VARSIZE(pResult, (VARHDRSZ + nPathLen));
	memcpy(VARDATA(pResult), sPath, nPathLen);
	
	PG_RETURN_TEXT_P(pResult);
}

/*
Datum EncryptVarchar(PG_FUNCTION_ARGS)
{
	if(PG_ARGISNULL(0) || PG_ARGISNULL(1))
		PG_RETURN_NULL();
		
	VarChar* pAlias			= (VarChar*)PG_GETARG_VARCHAR_P(0);
	VarChar* pPlain			= (VarChar*)PG_GETARG_VARCHAR_P(1);
	
	char* pBuffer			= XdbEncrypt(VARDATA(pAlias), VARDATA(pPlain));
	if(!pBuffer)
		PG_RETURN_NULL();
		
	int32 nResultSize	= (int32)strlen(pBuffer);
	VarChar* pResult			= (VarChar*)palloc(VARHDRSZ + nResultSize);
	VARATT_SIZEP(pResult)	= (VARHDRSZ + nResultSize);
	memcpy(VARDATA(pResult), pBuffer, nResultSize);
	
	PG_RETURN_VARCHAR_P(pResult);
}
*/