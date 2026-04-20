BIT = 32
#PLATFORM=LINUX
#PLATFORM=AIX
#PLATFORM=SOLARIS
PLATFORM=SOLARIS_X86
#PLATFORM=HP_IA
#PLATFORM=HP_PA

ifeq (${PLATFORM}, SOLARIS)
LIB_HOME=/home/jhyou/privacydb/2.0.4.1/build
else
LIB_HOME=/home/jhyou/privacydb/2.0.4.1/build
endif

LIB_HOME=/mnt/sf_shared/privacydb/2.0.4.1_src/build_solaris_x86
TEST_HOME=/usr/pdb_test/pdb_2.0.2.9

ifeq ($(PLATFORM),LINUX)
BITS = -m${BIT}
USER_DEF = -D_BIT_${BIT} -D_LINUX
endif

ifeq ($(PLATFORM),SOLARIS)
BITS = -m${BIT}
USER_DEF = -D_BIT_${BIT} -D_SOLARIS 
endif

ifeq ($(PLATFORM),SOLARIS_X86)
BITS = -m${BIT}
USER_DEF = -D_BIT_${BIT} -D_SOLARIS
endif

ifeq ($(PLATFORM),AIX)
BITS = -maix${BIT}
USER_DEF = -D_BIT_${BIT} -D_AIX 
endif

ifeq ($(PLATFORM), HP_IA)
ifeq ($(BIT), 32)
BITS = -milp${BIT}
else
BITS = -mlp${BIT}
endif
USER_DEF = -D_BIT_${BIT} -D__hpia 
endif

ifeq ($(PLATFORM), HP_IA)
LIB_EXT = sl
else
LIB_EXT = so
endif

CC = gcc
CXX = g++
