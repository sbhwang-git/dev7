#include "pdb.h"
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <math.h>
#include <string.h>
#include <ctype.h>

#ifdef _WINDOWS
#include <windows.h>
#pragma warning(disable:4311)
#else
#include <pthread.h>
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <unistd.h>
#include <stdarg.h>
#endif

#ifndef MAX_PATH
#define MAX_PATH	PATH_MAX
#endif

#ifdef _WINDOWS_64
typedef ULONG64			THashLongType;
#else
typedef unsigned long	THashLongType;
#endif

enum { IN_NONE=0x00000000, IN_KEY_ALLOCATED=0x00000001, IN_DATA_ALLOCATED=0x00000002, IN_DATA_CUSTOMIZE=0x00000004 }TAllocFlag;

THashLongType _HashKey_Num(THashLongType nKey)
{
    return (THashLongType)(nKey >> 4);
}

THashLongType _HashKey_Str(const char* pKey)
{
    unsigned long nHash	= 0;
    while (*pKey)
        nHash			= (nHash<<5) + nHash + *pKey++;

    return nHash;
}

void Internal_TNodeInfo_Init(Internal_TNodeInfo* pNodeInfo)
{
	pNodeInfo->pPtr				= NULL;
	pNodeInfo->pData			= NULL;
	pNodeInfo->pPrev			= NULL;
	pNodeInfo->pNext			= NULL;
	pNodeInfo->nFlag			= IN_NONE;
}

void Internal_TNodeInfo_Clear(Internal_TNodeInfo* pNodeInfo)
{
	if(pNodeInfo->nFlag	& IN_KEY_ALLOCATED)
	{
		if(pNodeInfo->pPtr)
		{
			free((void*)pNodeInfo->pPtr);
			pNodeInfo->pPtr		= NULL;
		}
	}

	if(pNodeInfo->nFlag	& IN_DATA_ALLOCATED)
	{
		if(pNodeInfo->pData)
		{
			free(pNodeInfo->pData);
			pNodeInfo->pData	= NULL;
		}
	}

	pNodeInfo->pData			= NULL;
	pNodeInfo->pPrev			= NULL;
	pNodeInfo->pNext			= NULL;
	pNodeInfo->nFlag			= IN_NONE;
}

void Internal_TList_Init(Internal_TList* pList)
{	
	pList->m_pFirstNode			= NULL;
	pList->m_pLastNode			= NULL;
	pList->m_pIndexNode			= NULL;
	pList->nCount				= 0;
}

void Internal_TList_Clear(Internal_TList* pList)
{
	Internal_TNodeInfo* pCurrentNode = pList->m_pFirstNode;
	Internal_TNodeInfo* pTempNode = NULL;
	while(pCurrentNode)
	{
		pTempNode				= pCurrentNode;
		pCurrentNode			= pCurrentNode->pNext;
		
		/*pNodeInfoPool->FreeMemory((void*)pTempNode);*/
		Internal_TNodeInfo_Clear(pTempNode);
		free((void*)pTempNode);
		pTempNode				= NULL;
	}
	
	pList->m_pFirstNode			= NULL;
	pList->m_pLastNode			= NULL;
	pList->m_pIndexNode			= NULL;

	pList->nCount				= 0;
}

Internal_TNodeInfo* Internal_TList_GetFirst(Internal_TList* pList) { pList->m_pIndexNode = pList->m_pFirstNode; return pList->m_pIndexNode; }

Internal_TNodeInfo* Internal_TList_GetNext(Internal_TList* pList) { pList->m_pIndexNode = pList->m_pIndexNode->pNext; return pList->m_pIndexNode; }

Internal_TNodeInfo* Internal_TList_GetLast(Internal_TList* pList) { return pList->m_pLastNode; }

int Internal_TList_IsEmpty(Internal_TList* pList) { return pList->m_pFirstNode ? 0 : 1; }

unsigned int Internal_TList_GetCount(Internal_TList* pList) { return pList->nCount; }

void _Internal_TList_Add(Internal_TList* pList, Internal_TNodeInfo* pNode)
{
	if(!pList->m_pFirstNode)
		pList->m_pFirstNode = pList->m_pLastNode = pNode;
	else
	{
		pList->m_pLastNode->pNext = pNode;
		pNode->pPrev			= pList->m_pLastNode;
		pList->m_pLastNode		= pNode;
	}

	if(pList->m_pFirstNode)
		pList->m_pFirstNode->pPrev = NULL;
	if(pList->m_pLastNode) 
		pList->m_pLastNode->pNext = NULL;

	pList->nCount++;
}

void Internal_TList_Add(Internal_TList* pList, void* pKey, void* pData, unsigned int nFlag)
{
	/*Internal_TNodeInfo* pNode = (Internal_TNodeInfo*)pNodeInfoPool->GetMemory();*/
	Internal_TNodeInfo* pNode	= (Internal_TNodeInfo*)malloc(sizeof(Internal_TNodeInfo));
	if(!pNode)
		return;
	Internal_TNodeInfo_Init(pNode);

	pNode->pPtr					= (void*)pKey;
	pNode->pData				= pData;
	pNode->nFlag				= nFlag;
	_Internal_TList_Add(pList, pNode);
}

void _Internal_TList_Insert(Internal_TList* pList, Internal_TNodeInfo* pPrev, Internal_TNodeInfo* pNode)
{
	if(!pList->m_pFirstNode || pPrev == pList->m_pLastNode)
	{
		_Internal_TList_Add(pList, pNode);
		return;
	}

	if(!pPrev)
	{
		pNode->pPrev = NULL;
		pNode->pNext = pList->m_pFirstNode;
		pList->m_pFirstNode->pPrev = pNode;
		pList->m_pFirstNode = pNode;
	}
	else
	{
		pNode->pPrev = pPrev;
		pNode->pNext = pPrev->pNext;
		pPrev->pNext = pNode;
		if(pNode->pNext)
			pNode->pNext->pPrev = pNode;
	}

	pList->nCount++;
}

void Internal_TList_Insert(Internal_TList* pList, Internal_TNodeInfo* pPrev, void* pKey, void* pData, unsigned int nFlag)
{
	/*Internal_TNodeInfo* pNode = (Internal_TNodeInfo*)pNodeInfoPool->GetMemory();*/
	Internal_TNodeInfo* pNode = (Internal_TNodeInfo*)malloc(sizeof(Internal_TNodeInfo));
	if(!pNode)
		return;
	Internal_TNodeInfo_Init(pNode);
	
	pNode->pPtr		= (void*)pKey;
	pNode->pData	= pData;
	pNode->nFlag	= nFlag;
	_Internal_TList_Insert(pList, pPrev, pNode);
}

void Internal_TList_Remove(Internal_TList* pList, Internal_TNodeInfo* pNode)
{
	if(pNode->pPrev)
		pNode->pPrev->pNext = pNode->pNext;
	else
		pList->m_pFirstNode = pNode->pNext;

	if(pNode->pNext)
		pNode->pNext->pPrev = pNode->pPrev;
	else
		pList->m_pLastNode = pNode->pPrev;

	pNode->pNext = NULL;
	pNode->pPrev = NULL;
	
	if(pList->m_pFirstNode) pList->m_pFirstNode->pPrev = NULL;
	if(pList->m_pLastNode) pList->m_pLastNode->pNext = NULL;

	pList->nCount--;

	Internal_TNodeInfo_Clear(pNode);
	free((void*)pNode);
}

Internal_TNodeInfo* Internal_TList_Find(Internal_TList* pList, void* pKey)
{
	Internal_TNodeInfo* pCurrentNode = pList->m_pFirstNode;
	while(pCurrentNode)
	{
		if(pCurrentNode->pPtr == pKey)
			return pCurrentNode;
		pCurrentNode = pCurrentNode->pNext;
	}

	return NULL;
}

Internal_TNodeInfo* Internal_TList_FindStr(Internal_TList* pList, void* pKey)
{
	Internal_TNodeInfo* pCurrentNode = pList->m_pFirstNode;
	while(pCurrentNode)
	{
		if(strcmp((char*)pCurrentNode->pPtr, (char*)pKey) == 0)
			return pCurrentNode;
		pCurrentNode = pCurrentNode->pNext;
	}

	return NULL;
}

THashTable* Hash_Create(unsigned int nBucketCnt)
{
	unsigned int i			= 0;

	THashTable* pHashTable	= (THashTable*)malloc(sizeof(THashTable));
	pHashTable->pBuckets	= (Internal_TList*)malloc(sizeof(Internal_TList) * nBucketCnt);
	pHashTable->nBucketCnt	= nBucketCnt;

	for(i=0; i<pHashTable->nBucketCnt; i++)
		Internal_TList_Init(&pHashTable->pBuckets[i]);

	return pHashTable;
}

void Hash_Clear(THashTable* pHashTable)
{
	unsigned int i			= 0;

	if(pHashTable->pBuckets)
	{
		for(i=0; i<pHashTable->nBucketCnt; i++)
			Internal_TList_Clear(&pHashTable->pBuckets[i]);

		free((void*)pHashTable->pBuckets);
		pHashTable->pBuckets= NULL;
	}

	free((void*)pHashTable);
}

void* Hash_Access(THashTable* pHashTable, void* pKey, void* pData, unsigned int nFlag, int nMode)
{
	THashLongType nHashValue	= _HashKey_Num((THashLongType)pKey);
	THashLongType nBucketIdx	= nHashValue % pHashTable->nBucketCnt;

	Internal_TList* pBucket		= &pHashTable->pBuckets[nBucketIdx];
	Internal_TNodeInfo* pNode	= Internal_TList_Find(pBucket, pKey);
	if(nMode == 0)
		return pNode ? pNode->pData : NULL;

	if(pNode)
	{
		if(nMode == 2)
			Internal_TList_Remove(pBucket, pNode);
		return NULL;
	}

	Internal_TList_Add(pBucket, pKey, pData, nFlag);

	return NULL;
}

void* Hash_AccessStr(THashTable* pHashTable, void* pKey, void* pData, unsigned int nFlag, int nMode)
{
	THashLongType nHashValue	= 0;
	THashLongType nBucketIdx	= 0;

	Internal_TList* pBucket		= NULL;
	Internal_TNodeInfo* pNode	= NULL;
	void* pRetData				= NULL;

	size_t nTextSize			= 0;
	char *pText					= NULL;

	nHashValue					= _HashKey_Str((const char*)pKey);
	nBucketIdx					= nHashValue % pHashTable->nBucketCnt;

	pBucket						= &pHashTable->pBuckets[nBucketIdx];
	pNode						= Internal_TList_FindStr(pBucket, pKey);

	if(nMode == 0)
		return pNode ? pNode->pData : NULL;

	if(pNode)
	{
		if(nMode == 2)
		{
			pRetData			= pNode->pData;
			Internal_TList_Remove(pBucket, pNode);
		}

		return pRetData;
	}

	if(nFlag & IN_KEY_ALLOCATED)
	{
		nTextSize				= strlen((char*)pKey) + 1;
		pText					= (char*)malloc(nTextSize);
		memmove(pText, pKey, nTextSize);
	}

	Internal_TList_Add(pBucket, pText, pData, nFlag);

	return NULL;
}

void* Hash_Get(THashTable* pHashTable, void* pKey)
{
	return Hash_Access(pHashTable, pKey, NULL, 0, 0);
}

void Hash_Set(THashTable* pHashTable, void* pKey, void* pData, unsigned int nFlag)
{
	Hash_Access(pHashTable, pKey, pData, nFlag, 1);
}

void* Hash_Remove(THashTable* pHashTable, void* pKey)
{
	return Hash_Access(pHashTable, pKey, NULL, 0, 2);
}

void* Hash_GetStr(THashTable* pHashTable, void* pKey)
{
	return Hash_AccessStr(pHashTable, pKey, NULL, 0, 0);
}

void Hash_SetStr(THashTable* pHashTable, void* pKey, void* pData, unsigned int nFlag)
{
	Hash_AccessStr(pHashTable, pKey, pData, nFlag, 1);
}

void Hash_RemoveStr(THashTable* pHashTable, void* pKey)
{
	Hash_AccessStr(pHashTable, pKey, NULL, 0, 2);
}

Internal_TNodeInfo* Hash_Navigate(THashTable* pHashTable, int (*pFunc)(void*, Internal_TNodeInfo*), void* pParam)
{
	unsigned int i			= 0;
	Internal_TList* pList		= NULL;
	Internal_TNodeInfo* pNode	= NULL;

	if(pHashTable->pBuckets)
	{
		for(i=0; i<pHashTable->nBucketCnt; i++)
		{
			pList		= &pHashTable->pBuckets[i];
			pNode 		= pList->m_pFirstNode;
			while(pNode)
			{
				if(pFunc(pParam, pNode))
					return pNode;
				pNode = pNode->pNext;
			}
		}
	}

	return NULL;
}

/*
	// Test Code
	char a[] = "a1234567890";
	char b[] = "b12345678";
	char c[] = "c1234567801234567890";
	char d[] = "d12345678";
	char e[] = "c123456780123456789012345";

	THashTable* pHashTable	= Hash_Create(3);

	Hash_SetStr(pHashTable, (void*)a, (void*)100);
	Hash_SetStr(pHashTable, (void*)e, (void*)200);
	Hash_SetStr(pHashTable, (void*)d, (void*)300);
	Hash_SetStr(pHashTable, (void*)b, (void*)400);
	Hash_SetStr(pHashTable, (void*)c, (void*)500);

	int n	= (int)Hash_GetStr(pHashTable, (void*)b);
	n		= (int)Hash_GetStr(pHashTable, (void*)a);
	n		= (int)Hash_GetStr(pHashTable, (void*)e);

	Hash_RemoveStr(pHashTable, a);
	n		= (int)Hash_GetStr(pHashTable, (void*)a);
	n		= (int)Hash_GetStr(pHashTable, (void*)c);

	Hash_Clear(pHashTable);

	// Only C++ Test Code
	THashTable* pHashTable	= Hash_Create(3);
	{
		char a[] = "a1234567890";
		char b[] = "b12345678";
		char c[] = "c1234567801234567890";
		char d[] = "d12345678";
		char e[] = "c123456780123456789012345";

		Hash_SetStr(pHashTable, (void*)a, (void*)100);
		Hash_SetStr(pHashTable, (void*)e, (void*)200);
		Hash_SetStr(pHashTable, (void*)d, (void*)300);
		Hash_SetStr(pHashTable, (void*)b, (void*)400);
		Hash_SetStr(pHashTable, (void*)c, (void*)500);
	}

	int n	= (int)Hash_GetStr(pHashTable, (void*)"b12345678");					//b
	n		= (int)Hash_GetStr(pHashTable, (void*)"a1234567890");				//a
	n		= (int)Hash_GetStr(pHashTable, (void*)"c123456780123456789012345");	//e

	Hash_RemoveStr(pHashTable, "a1234567890");									//a
	n		= (int)Hash_GetStr(pHashTable, (void*)"a1234567890");				//a
	n		= (int)Hash_GetStr(pHashTable, (void*)"c1234567801234567890");		//c

	Hash_Clear(pHashTable);
*/
