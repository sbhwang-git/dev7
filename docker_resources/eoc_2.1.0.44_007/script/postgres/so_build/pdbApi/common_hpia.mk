BIT = 64
PLATFORM=HP_IA

LIB_HOME=/home/kulee/pdb21/test/build_hpia/64bit/eoc/lib

##ifeq ($(BIT), 32)
##BITS = -milp${BIT}
##else
BITS = -mlp${BIT}
##endif
USER_DEF = -D_BIT_${BIT} -D__hpia -d_hpia #-D_KSC_DEBUG_
##endif

LIB_EXT = so

CC = gcc
CXX = g++
