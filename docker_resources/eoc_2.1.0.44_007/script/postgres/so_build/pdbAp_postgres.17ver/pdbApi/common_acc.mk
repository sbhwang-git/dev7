BIT = 32
#BITS=+DA2.0W
BITS = +DD$(BIT)

## 32bit
SIGAR_LIB_32  = -lsigar-pa-hpux-11
## 64bit -- > ¾øÀ½.
#SIGAR_LIB_64  = -lsigar-pa64-hpux-11

#PLATFORM=WIN
#PLATFORM=LINUX
#PLATFORM=AIX
#PLATFORM=SOLARIS
#PLATFORM=SOLARIS_X86
#PLATFORM=HP_IA
PLATFORM=HP_PA

LIB_HOME=/home/project/privacydb/lib_2.0.2.x
TEST_HOME=/usr/pdb_test/pdb_2.0.2.x

USER_DEF = -D_BIT_${BIT} -D_HP_PA -AA
USER_DEF_CC = -D_BIT_${BIT} -D_HP_PA -Ae

LIB_EXT = sl

CC = cc
CXX = aCC
