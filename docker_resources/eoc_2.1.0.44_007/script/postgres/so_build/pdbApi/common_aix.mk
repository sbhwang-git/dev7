BIT = 64
#PLATFORM=LINUX
PLATFORM=AIX
#PLATFORM=SOLARIS
#PLATFORM=SOLARIS_X86
#PLATFORM=HP_IA
#PLATFORM=HP_PA

LIB_HOME=/home/${USER}/workspace/build_aix/64bit/eoc/lib
TEST_HOME=/usr/pdb_test/pdb_2.0.2.9

#ifeq (${PLATFORM}, SOLARIS)
#LIB_HOME=/export/home/project/privacydb/lib_2.0.2.x
#else
#LIB_HOME=/home/project/privacydb/lib_2.0.2.x
#endif

#TEST_HOME=/usr/pdb_test/pdb_2.0.2.x

#ifeq ($(PLATFORM),LINUX)
#BITS = -m${BIT}
#$USER_DEF = -D_BIT_${BIT} -D_LINUX -D_KSC_DEBUG_
#endif

#ifeq ($(PLATFORM),SOLARIS)
#BITS = -m${BIT}
#USER_DEF = -D_BIT_${BIT} -D_SOLARIS 
#endif

#ifeq ($(PLATFORM),AIX)
BITS = -maix${BIT}
USER_DEF = -D_BIT_${BIT} -D_AIX -D_FOR_CC
#endif

#ifeq ($(PLATFORM), HP_IA)
#ifeq ($(BIT), 32)
#BITS = -milp${BIT}
#else
#BITS = -mlp${BIT}
#endif
#USER_DEF = -D_BIT_${BIT} -D__hpia 
#endif

#ifeq ($(PLATFORM), HP_IA)
#LIB_EXT = sl
#else
LIB_EXT = so
#endif

CC = gcc
CXX = g++
