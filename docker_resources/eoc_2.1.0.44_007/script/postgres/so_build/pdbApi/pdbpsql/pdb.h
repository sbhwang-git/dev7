#ifndef _PDB_DEFINED
#define _PDB_DEFINED

typedef struct Internal_TNodeInfo
{
	void*						pPtr;
	void*						pData;
	struct Internal_TNodeInfo*	pPrev;
	struct Internal_TNodeInfo*	pNext;
	unsigned int				nFlag;
}Internal_TNodeInfo;

typedef struct Internal_TList
{
	unsigned int	nCount;

	struct Internal_TNodeInfo*	m_pFirstNode;
	struct Internal_TNodeInfo*	m_pLastNode;
	struct Internal_TNodeInfo*	m_pIndexNode;
}Internal_TList;

typedef struct THashTable
{
	Internal_TList* pBuckets;
	unsigned int nBucketCnt;
}THashTable;

THashTable* Hash_Create(unsigned int nBucketCnt);
void Hash_Clear(THashTable* pHashTable);
void* Hash_Access(THashTable* pHashTable, void* pKey, void* pData, unsigned int nFlag, int nMode);
void* Hash_AccessStr(THashTable* pHashTable, void* pKey, void* pData, unsigned int nFlag, int nMode);
void* Hash_Get(THashTable* pHashTable, void* pKey);
void Hash_Set(THashTable* pHashTable, void* pKey, void* pData, unsigned int nFlag);
void* Hash_Remove(THashTable* pHashTable, void* pKey);
void* Hash_GetStr(THashTable* pHashTable, void* pKey);
void Hash_SetStr(THashTable* pHashTable, void* pKey, void* pData, unsigned int nFlag);
void Hash_RemoveStr(THashTable* pHashTable, void* pKey);
Internal_TNodeInfo* Hash_Navigate(THashTable* pHashTable, int (*pFunc)(void*, Internal_TNodeInfo*), void* pParam);

#endif
