##### Base Setup #####
export JAVA_HOME="/app/java-1.8.0.462.b08-1"
export CATALINA_HOME="/app/hftomcat"
export INSTANCE_NAME=`hostname`
export HOST_ADDRESS=0.0.0.0
export CATALINA_BASE="$CATALINA_HOME"
export CATALINA_LOG_DIR="/app/logs"
export CATALINA_OUT="$CATALINA_LOG_DIR/catalina.out"
export CATALINA_PID="$CATALINA_BASE/catalina.pid"
export CATALINA_TMPDIR="$CATALINA_BASE/temp"
export LD_LIBRARY_PATH="$CATALINA_HOME/lib:$LD_LIBRARY_PATH"

################### PrivacyDB ########################
export PDB_EOC_HOME=/app/privacydb/eoc_2.1.0.44_007
export LD_LIBRARY_PATH=$PDB_EOC_HOME/lib:$LD_LIBRARY_PATH
export KS_CM_PATH=$PDB_EOC_HOME/lib/libKeySharpCrypto.so
export PATH=$PATH:$PDB_EOC_HOME/lib

##### JVM Options #####
CATALINA_OPTS="$CATALINA_OPTS -DSERVER_NAME=$INSTANCE_NAME"
CATALINA_OPTS="$CATALINA_OPTS -server"
CATALINA_OPTS="$CATALINA_OPTS -XX:+DoEscapeAnalysis"
CATALINA_OPTS="$CATALINA_OPTS -XX:+UseParallelGC"
CATALINA_OPTS="$CATALINA_OPTS -XX:+UseParallelOldGC"
CATALINA_OPTS="$CATALINA_OPTS -Xms6144m -Xmx6144m -Xss1m"
CATALINA_OPTS="$CATALINA_OPTS -XX:MetaspaceSize=128m -XX:MaxMetaspaceSize=512m"
CATALINA_OPTS="$CATALINA_OPTS -verbose:gc"
CATALINA_OPTS="$CATALINA_OPTS -Xloggc:$CATALINA_LOG_DIR/gc.log.`date +%Y%m%d%H%M%S`"
CATALINA_OPTS="$CATALINA_OPTS -XX:+HeapDumpOnOutOfMemoryError"
CATALINA_OPTS="$CATALINA_OPTS -XX:HeapDumpPath=$CATALINA_LOG_DIR"
CATALINA_OPTS="$CATALINA_OPTS -Djava.awt.headless=true"
CATALINA_OPTS="$CATALINA_OPTS -Djava.net.preferIPv4Stack=true"
CATALINA_OPTS="$CATALINA_OPTS -Djava.security.egd=file:/dev/./urandom"
CATALINA_OPTS="$CATALINA_OPTS -Dfile.encoding=utf-8"
CATALINA_OPTS="$CATALINA_OPTS -Dlog4j2.formatMsgNoLookups=true" # log4j issue

##### Port Configuration #####
JAVA_OPTS="$JAVA_OPTS -Dhf_http_port=8080"
JAVA_OPTS="$JAVA_OPTS -Dhf_https_port=8443"
JAVA_OPTS="$JAVA_OPTS -Dhf_ajp_port=8009"
JAVA_OPTS="$JAVA_OPTS -Dhf_shutdown_port=8005"

##### jennifer #####
# SPRING_PROFILES_ACTIVE ȯ�� ����(dev, prod)�� �̿��Ͽ� jennifer ���� ���� ���� ����. jennifer�� ��� prod������ ���� 
# if [ "$PROFILE" = "dev" ]; then �����Ͽ����� dev���� jennifer �ߴ� ���� Ȯ���� ������. �⺻�� ��̱� ������ prod�� ������
PROFILE=${SPRING_PROFILES_ACTIVE}
if [ "$PROFILE" = "prod" ]; then
JAVA_OPTS=" $JAVA_OPTS -Djennifer.config=/app/jennifer/conf/sch.conf -javaagent:/app/jennifer/jennifer.jar"
fi

##### Extra Configuration #####
JAVA_OPTS="$JAVA_OPTS -Dhf_access_log=$CATALINA_LOG_DIR"
JAVA_OPTS="$JAVA_OPTS -Dhf_jvmRoute=$INSTANCE_NAME"
JAVA_OPTS="$JAVA_OPTS -Dhf_host_address=$HOST_ADDRESS"
JAVA_OPTS="$JAVA_OPTS -Dhf_http_protocol=HTTP/1.1"
JAVA_OPTS="$JAVA_OPTS -Dhf_ajp_protocol=AJP/1.3"
JAVA_OPTS="$JAVA_OPTS -Dhf_context_cachingAllowed=true"
JAVA_OPTS="$JAVA_OPTS -Dhf_context_cacheMaxSize=10240"
JAVA_OPTS="$JAVA_OPTS -Dhf_context_cacheObjectMaxSize=512"
JAVA_OPTS="$JAVA_OPTS -Dhf_context_cacheTtl=5000"

##### Whatap Configuration #####
#export WHATAP_HOME="/app/whatap"
#WHATAP_JAR=`ls ${WHATAP_HOME}/whatap.agent-*.jar | sort | tail -1`
#JAVA_OPTS="${JAVA_OPTS} -javaagent:${WHATAP_JAR} "
#JAVA_OPTS="${JAVA_OPTS} -Dwhatap.oname=$INSTANCE_NAME"
#JAVA_OPTS="${JAVA_OPTS} -Dwhatap.onode=$INSTANCE_NAME"
#JAVA_OPTS="${JAVA_OPTS} -Dwhatap.okind=homepage"

echo "======================================================================================"
echo " - JAVA HOME        : $JAVA_HOME"
echo " - HYPERFRAME HOME  : $CATALINA_HOME"
echo " - INSTANCE NAME    : $INSTANCE_NAME"
echo " - INSTANCE LOG DIR : $CATALINA_LOG_DIR"
echo " - HTTP PORT        : 8080"
echo " - AJP PORT         : 8009"
echo "======================================================================================"
