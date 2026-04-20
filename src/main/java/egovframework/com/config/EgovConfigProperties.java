package egovframework.com.config;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.Properties;

import org.egovframe.rte.fdl.property.impl.EgovPropertyServiceImpl;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.PropertySource;
import org.springframework.context.annotation.PropertySources;
import org.springframework.core.env.Environment;
import org.springframework.core.io.ClassPathResource;

@Configuration
@PropertySources({
	@PropertySource("classpath:/application-${spring.profiles.active}.properties")
})
public class EgovConfigProperties {

	@Autowired
	Environment env;
	
	@Bean(destroyMethod="destroy")
	public EgovPropertyServiceImpl propertiesService() {
		Map<String, String> properties = new HashMap<>();
		properties.put("pageUnit", "10");
		properties.put("pageSize", "10");

		EgovPropertyServiceImpl egovPropertyServiceImpl = new EgovPropertyServiceImpl();
		egovPropertyServiceImpl.setProperties(properties);
		return egovPropertyServiceImpl;
	}
	
	@Bean(name = "globalsProperties")
    public Properties globalsProperties() throws IOException {
        String activeProfile = env.getProperty("spring.profiles.active"); // 현재 활성화된 프로파일 확인 기본은        
        String profileFile = "application-" + activeProfile + ".properties"; // 프로파일에 맞는 파일 경로 설정
        
        Properties properties = new Properties();
        properties.load(new ClassPathResource(profileFile).getInputStream());
        return properties;
    }

}
