package egovframework.com.config;

import java.util.EnumSet;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.DispatcherType;

import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.filter.CharacterEncodingFilter;
import org.tuckey.web.filters.urlrewrite.UrlRewriteFilter;

import egovframework.com.filter.TraceContextFilter;
import io.opentelemetry.api.trace.Tracer;

@Configuration
public class EgovConfigFilter {
	
	@Bean
    public FilterRegistrationBean<CharacterEncodingFilter> encodingFilter() {
        CharacterEncodingFilter filter = new CharacterEncodingFilter();
        filter.setEncoding("UTF-8");
        filter.setForceEncoding(true);

        FilterRegistrationBean<CharacterEncodingFilter> registrationBean = new FilterRegistrationBean<>();
        registrationBean.setFilter(filter);
        registrationBean.addUrlPatterns("*.do"); // web.xml의 <url-pattern>에 해당
        registrationBean.setDispatcherTypes(EnumSet.allOf(DispatcherType.class));
        registrationBean.setName("encodingFilter");
        registrationBean.setOrder(1); // 우선순위

        return registrationBean;
    }

//     추후 확인 후 적용
//    @Bean
//    public FilterRegistrationBean<KeywordFilter> keywordFilter() {
//        FilterRegistrationBean<KeywordFilter> regBean = new FilterRegistrationBean<>();
//        regBean.setFilter(new KeywordFilter());
//        regBean.addUrlPatterns("/*");
//        regBean.setOrder(3); // 우선순위
//        return regBean;
//    }
    
    @Bean
    public FilterRegistrationBean<UrlRewriteFilter> urlRewriteFilter() {
        FilterRegistrationBean<UrlRewriteFilter> registrationBean = new FilterRegistrationBean<>();
        registrationBean.setFilter(new UrlRewriteFilter());
        registrationBean.setName("UrlRewriteFilter");
        registrationBean.addUrlPatterns("/*");

        Map<String, String> initParams = new HashMap<>();
        initParams.put("logLevel", "INFO");
        initParams.put("confPath", "/WEB-INF/urlrewrite.xml");
        registrationBean.setInitParameters(initParams);

        registrationBean.setOrder(3); // 가장 마지막에 적용 (필요시 순서 조정 가능)
        return registrationBean;
    }
    
    @Bean
    public TraceContextFilter traceContextFilter(Tracer tracer) {
        return new TraceContextFilter(tracer);
    }

    @Bean
    public FilterRegistrationBean<TraceContextFilter> filterRegistrationBean(TraceContextFilter traceContextFilter) {
        FilterRegistrationBean<TraceContextFilter> registrationBean = new FilterRegistrationBean<>();
        registrationBean.setFilter(traceContextFilter);
        registrationBean.addUrlPatterns("/*"); // 모든 요청에 대해 필터를 적용
        registrationBean.setOrder(2); // TraceContextFilter가 2번째로 실행되도록 설정
        return registrationBean;
    }
    
}
