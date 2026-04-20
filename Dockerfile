# rocky + tomcat + java
FROM gneidevimg-rdusbjvk.scr.gkr-west.scp-in.com/baseimg/tomcat:v9.0.110

#configmap에 설정된 정보 사용. 주석처리함
#ARG BUILD_ENV="dev"

# WAR 파일 복사 (이름을 ROOT.war로 하면 context path 없이 "/"로 바로 접근 가능)
COPY build/libs/cne-sch-1.0.0.war /app/webapps/ROOT.war

# root 사용자로 권한 변경 후, 아래에서 app 사용자로 변경
USER root

# Tomcat 설정. 사용자 정의 server.xml 복사
COPY docker_resources/tomcat/server.xml /app/hftomcat/conf/server.xml
COPY docker_resources/tomcat/ROOT.xml /app/hftomcat/conf/Catalina/localhost/ROOT.xml
# setenv.sh 복사 및 실행 권한 부여
COPY docker_resources/tomcat/setenv.sh /app/hftomcat/bin/setenv.sh
RUN chmod +x /app/hftomcat/bin/setenv.sh

# Jennifer
RUN mkdir -p /app/jennifer
COPY docker_resources/jennifer /app/jennifer
RUN chmod -R 700 /app/jennifer/

# DB 암호화 관련 (폴더 복사 및 권한부여, profile 변경 및 DB 암복호화 관련 실행)
RUN mkdir -p /app/privacydb/eoc_2.1.0.44_007
# 'docker_resources/tomcat/eoc_2.1.0.44_007' 폴더를 '/app/privacydb/eoc_2.1.0.44_007'으로 복사
COPY docker_resources/eoc_2.1.0.44_007 /app/privacydb/eoc_2.1.0.44_007
# 환경변수 설정 파일 실행
RUN chmod -R 755 /app/privacydb/eoc_2.1.0.44_007/
# PrivacyDB 환경 변수 설정
ENV PDB_EOC_HOME=/app/privacydb/eoc_2.1.0.44_007
ENV LD_LIBRARY_PATH=$PDB_EOC_HOME/lib:$LD_LIBRARY_PATH
ENV KS_CM_PATH=$PDB_EOC_HOME/lib/libKeySharpCrypto.so
ENV PATH=$PATH:$PDB_EOC_HOME/lib

# 80포트 노출
EXPOSE 8080

#configmap에 설정된 정보 사용. 주석처리함
#ENV SPRING_PROFILES_ACTIVE=${SPRING_PROFILES_ACTIVE}

# 권한을 'app' 사용자로 변경
RUN chown -R app:app /app/webapps \
    && chown -R app:app /app/hftomcat/conf/server.xml \
    && chown -R app:app /app/hftomcat/conf/Catalina/localhost/ROOT.xml \
    && chown -R app:app /app/hftomcat/bin/setenv.sh \
    && chown -R app:app /app/privacydb \
    && chown -R app:app /app/jennifer

# 이후, 컨테이너는 'app' 사용자로 실행
USER app

# DB 암호화 실행
RUN /app/privacydb/eoc_2.1.0.44_007/lib/pdbsync

# Tomcat 실행 명령어 (FROM 이미지에 ENDPOINT로 실행명령어 있기에 주석처리함)
#CMD ["/app/tomcat/bin/catalina.sh", "run"]