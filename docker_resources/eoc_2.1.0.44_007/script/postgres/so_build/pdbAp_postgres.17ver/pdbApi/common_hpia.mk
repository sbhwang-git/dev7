BIT = 32
BITS =
#BITS = -mlp$(BIT)

#PLATFORM=WIN
#PLATFORM=LINUX
#PLATFORM=AIX
#PLATFORM= SOLARIS
#PLATFORM=SOLARIS_X86
PLATFORM=HP_IA
#PLATFORM=HP_PA

LIB_HOME=/home/jhyou/2.0.4.1_src/build
#LIB_HOME=/home/project/privacydb/lib_2.0.2.x
TEST_HOME=/usr/pdb_test/pdb_2.0.2.x

USER_DEF = -D_BIT_${BIT}
USER_DEF_CC = -D_BIT_${BIT}

LIB_EXT = so

CC = gcc
CXX = g++
