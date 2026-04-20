package egovframework;

import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.web.servlet.error.ErrorMvcAutoConfiguration;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

@SpringBootApplication(exclude = {ErrorMvcAutoConfiguration.class})
public class EgovBootApplication extends SpringBootServletInitializer {
	
	@Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
		// 외부 tomcat 사용
        return application.sources(EgovBootApplication.class);
    }

	/* 외부 톰켓 사용으로 주석 처리함
	public static void main(String[] args) {
		SpringApplication.run(EgovBootApplication.class, args);
	}
	*/
}
