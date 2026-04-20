BIT = 64

## 32bit
SIGAR_LIB_32  = sigar-ppc-aix-5
## 64bit
SIGAR_LIB_64  = sigar-ppc64-aix-5

#PLATFORM=LINUX
PLATFORM=AIX
#PLATFORM=SOLARIS
#PLATFORM=SOLARIS_X86
#PLATFORM=HP_IA
#PLATFORM=HP_PA

LIB_HOME=/home/project/privacydb/lib_2.0.2.x
TEST_HOME=/usr/pdb_test/pdb_2.0.2.x

BITS = -maix${BIT}
USER_DEF = -D_BIT_${BIT} -D_AIX 

LIB_EXT = so

CC = gcc
CXX = g++
