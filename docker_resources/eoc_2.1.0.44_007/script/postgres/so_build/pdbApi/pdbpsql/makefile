include ../common.mk

.SUFFIXES:.c.C.a.cpp

SRC_C = pdbpsql.c pdb.c
OBJS_C = pdbpsql.o pdb.o
CFLAGS = -fPIC -I/home/postgres/privacydb/pgsql/include/server
LIBS = $(LIB_HOME)

OUT_FILE = $(LIB_HOME)/libpdbpsql.${LIB_EXT}

shared: ${OBJS_C}
	${CC} ${OBJS_C} $(BITS) ${USER_DEF} -L$(LIBS) -ldl -lpthread -lpdbo.Crypto -shared -o ${OUT_FILE}
${OBJS_C}: ${SRC_C}
	${CC} ${INCLUDES} $(BITS) ${CFLAGS} ${USER_DEF} -c ${SRC_C}

install:
	rm -f /usr/local/pgsql/lib/libpdbpsql.so
	cp ${OUT_FILE} /usr/local/pgsql/lib/

clean:
	rm -f ${OUT_FILE} $(OBJS_C)
