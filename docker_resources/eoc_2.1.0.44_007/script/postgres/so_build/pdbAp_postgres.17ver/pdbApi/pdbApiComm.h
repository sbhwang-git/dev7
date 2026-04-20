#ifndef PDB_API_COMM_H
#define PDB_API_COMM_H

#ifdef _MSC_VER
#include "../../../PolicyServer/EOC/EocExt.h"
//#include "pdbResource/pdbResourceExt.h"
#else
#include "../../PolicyServer/EOC/EocExt.h"
//#include "pdbResource/pdbResourceExt.h"
#endif

#ifdef _MSC_VER
#ifdef WIN64
	#ifdef _DEBUG
		#pragma comment (lib, "../../../../Bin/x64/Debug/pdbo.Crypto.lib")
		//#pragma comment (lib, "../x64/Debug/pdbResource.lib")
	#else
		#pragma comment (lib, "../../../../Bin/x64/Release/pdbo.Crypto.lib")
		//#pragma comment (lib, "../x64/Release/pdbResource.lib")
	#endif
#elif WIN32
	#ifdef _DEBUG
		#pragma comment (lib, "../../../../Bin/x86/Debug/pdbo.Crypto.lib")
		//#pragma comment (lib, "../x86/Debug/pdbResource.lib")
	#else
		#pragma comment (lib, "../../../../Bin/x86/Release/pdbo.Crypto.lib")
		//#pragma comment (lib, "../x86/Release/pdbResource.lib")
	#endif
#endif
#endif
#endif