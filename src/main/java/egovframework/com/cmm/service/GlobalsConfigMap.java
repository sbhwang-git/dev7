package egovframework.com.cmm.service;

import javax.annotation.PostConstruct;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.PropertySource;
import org.springframework.context.annotation.PropertySources;
import org.springframework.core.env.Environment;

/**
 *  Class Name : Globals.java
 *  Description : 시스템 구동 시 프로퍼티를 통해 사용될 전역변수를 정의한다. (k8s configmap 사용시 egov에서 정상적으로 읽을 수 없기에 env로 구분하여 처리함)
 */ 
@Configuration
@PropertySources({
	@PropertySource("classpath:/application-${spring.profiles.active}.properties")
})
public class GlobalsConfigMap {
	@Autowired
	Environment env;

	//ProxyServer
	public String proxyServer = "";
	//Api 암호화 키값
	public String apiSecretKey = "";
	// Aes 암/복호화 Key 설정
	public String aesSecretKey = "";
	//easycerti uprivacy safer 개인정보필터링 API SERVER
	public String uprivacyApiServer = "";
	//easycerti uprivacy safer 개인정보필터링 HOST NAME
	public String uprivacyHostName = "";
	//easycerti uprivacy safer 개인정보필터링 HOST PORT
	public String uprivacyHostPort = "";
	//문서뷰어서버
	public String docServerIp = "";
	//SMTP host
	public String mailSmtpHost = "";
	//PasswordAuthentication 메일 비밀번호
	public String authMailPass = "";
	//Penta 서버 url
	public String pentaUrl = "";
	//iSIGN 관리자 Open API Secret Key
	public String iSignSecretKey = "";
		
	// 정적 접근을 위한 static 필드 추가
    private static GlobalsConfigMap instance;
    
	@PostConstruct
	void init() {		
		instance = this; // 현재 빈 인스턴스를 static 필드에 보관
		
		proxyServer = env.getProperty("Globals.ProxyServer");
		apiSecretKey = env.getProperty("Globals.apiSecretKey");
		aesSecretKey = env.getProperty("Globals.AesSecretKey");
		uprivacyApiServer = env.getProperty("Globals.uprivacyApiServer");
		uprivacyHostName = env.getProperty("Globals.uprivacyHostName");
		uprivacyHostPort = env.getProperty("Globals.uprivacyHostPort");
		docServerIp = env.getProperty("Globals.docServerIp");
		mailSmtpHost = env.getProperty("Globals.mailSmtpHost");
		authMailPass = env.getProperty("Globals.authMailPass");
		pentaUrl = env.getProperty("Globals.pentaUrl");
		iSignSecretKey = env.getProperty("Globals.iSignSecretKey");
	}
    
	// 정적 접근용 getter
	public static String getProxyServer() {
        return instance.proxyServer;
    }
	public static String getApiSecretKey() {
        return instance.apiSecretKey;
    }
    public static String getAesSecretKey() {
        return instance.aesSecretKey;
    }
    public static String getUprivacyApiServer() {
        return instance.uprivacyApiServer;
    }
    public static String getUprivacyHostName() {
        return instance.uprivacyHostName;
    }
    public static String getUprivacyHostPort() {
        return instance.uprivacyHostPort;
    }
    public static String getDocServerIp() {
        return instance.docServerIp;
    }
    public static String getMailSmtpHost() {
        return instance.mailSmtpHost;
    }
    public static String getAuthMailPass() {
        return instance.authMailPass;
    }
	public static String getPentaUrl() {
		return instance.pentaUrl;
	}
	public static String getISignSecretKey() {
		return instance.iSignSecretKey;
	}
}