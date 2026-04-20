package egovframework.com.config;

import java.util.Objects;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.env.Environment;
import org.springframework.session.web.http.CookieSerializer;
import org.springframework.session.web.http.DefaultCookieSerializer;

@Configuration
public class SessionCookieConfig {
	@Autowired
	Environment env;
	
    @Bean
    public CookieSerializer cookieSerializer() {
        DefaultCookieSerializer serializer = new DefaultCookieSerializer();
        serializer.setCookieName("CNESESSIONID");  // 세션 쿠키 이름 변경
        serializer.setSameSite("None");          // SameSite=None 설정
        serializer.setUseSecureCookie(true);     // Secure 쿠키 설정 (HTTPS 환경에서 필요)

        String activeProfile = env.getProperty("spring.profiles.active");
        
        if(!Objects.toString(activeProfile,"").equals("local")) {
        	serializer.setDomainName("cne.go.kr");  // 도메인 이름 설정 (서브도메인 간 공유)
        }
        
        return serializer;
    }
}