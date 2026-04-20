package egovframework.com.config;

import java.util.List;
import java.util.Properties;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationContext;
import org.springframework.context.ApplicationContextAware;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Import;
import org.springframework.web.method.support.HandlerMethodArgumentResolver;
import org.springframework.web.servlet.HandlerExceptionResolver;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.ViewControllerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import org.springframework.web.servlet.handler.SimpleMappingExceptionResolver;

import egovframework.com.cmm.service.Globals;
import egovframework.nfu.com.interceptor.SystemBaseInterceptor;
import egovframework.nfu.utlsch.CustomArgumentResolver;

@Configuration
@Import({
		EgovConfigAspect.class,
		EgovConfigCommon.class,
		EgovConfigDatasource.class,
		EgovConfigMapper.class,
		EgovConfigProperties.class,
		EgovConfigTransaction.class,
		EgovConfigValidation.class,
		CustomArgumentResolver.class
})
public class EgovConfigWeb implements WebMvcConfigurer, ApplicationContextAware {

	@Autowired
    private SystemBaseInterceptor systemBaseInterceptor;

	private ApplicationContext applicationContext;

	public void setApplicationContext(final ApplicationContext applicationContext) {
		this.applicationContext = applicationContext;
	}

	@Override
    public void addArgumentResolvers(List<HandlerMethodArgumentResolver> resolvers) {
        resolvers.add(new CustomArgumentResolver());
    }
	
	@Override
	public void addInterceptors(InterceptorRegistry registry) {
		registry.addInterceptor(systemBaseInterceptor).addPathPatterns("/**/*.do");
	}
    
	@Override
	public void configureHandlerExceptionResolvers(List<HandlerExceptionResolver> resolvers) {
	    Properties exceptionMappings = new Properties();
	    exceptionMappings.setProperty("org.springframework.dao.DataAccessException", "cmm/error/dataAccessFailure");
	    exceptionMappings.setProperty("org.springframework.transaction.TransactionException", "cmm/error/transactionFailure");
	    exceptionMappings.setProperty("org.egovframe.rte.fdl.cmmn.exception.EgovBizException", "cmm/error/egovError");
	    exceptionMappings.setProperty("org.springframework.security.AccessDeniedException", "cmm/error/accessDenied");

	    Properties statusCodes = new Properties();
	    statusCodes.setProperty("cmm/error/dataAccessFailure", "500");
	    statusCodes.setProperty("cmm/error/transactionFailure", "500");
	    statusCodes.setProperty("cmm/error/egovError", "500");
	    statusCodes.setProperty("cmm/error/accessDenied", "403");

	    SimpleMappingExceptionResolver smer = new SimpleMappingExceptionResolver();
	    smer.setDefaultErrorView("cmm/error/egovError");
	    smer.setExceptionMappings(exceptionMappings);
	    smer.setStatusCodes(statusCodes);
	    smer.setWarnLogCategory("org.egovframe.web.Exception"); // Optional: 로그 카테고리 지정

	    // 클라이언트 중단 예외는 무시
	    smer.setExcludedExceptions(org.apache.catalina.connector.ClientAbortException.class);
	    
	    resolvers.add(smer);
	}
		
	// -------------------------------------------------------------
	// RequestMappingHandlerMapping 설정 View Controller 추가
	// -------------------------------------------------------------
	@Override
	public void addViewControllers(ViewControllerRegistry registry) {
		registry.addViewController("/cmmn/validator.do").setViewName("cmmn/validator");
		registry.addViewController("/").setViewName("forward:/index.jsp");
	}
	
	@Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
		// /upload_sch/data/files/2016~2018/ 하위 디렉토리의 파일들이 /nas/sch/old/upload/data/files/2016~2018/에 존재하여 추가
		registry.addResourceHandler("/upload_sch/data/files/2016/**")	
    			.addResourceLocations("file:" + Globals.SCH_FILE_ROOT + "/old/upload/data/files/2016/");
		
		registry.addResourceHandler("/upload_sch/data/files/2017/**")	
    			.addResourceLocations("file:" + Globals.SCH_FILE_ROOT + "/old/upload/data/files/2017/");
		
		registry.addResourceHandler("/upload_sch/data/files/2018/**")	
    			.addResourceLocations("file:" + Globals.SCH_FILE_ROOT + "/old/upload/data/files/2018/");
		
        registry.addResourceHandler("/upload_sch/**")
                .addResourceLocations("file:" + Globals.SCH_FILE_ROOT + "/upload_sch/");
    }

}
