package egovframework.nfu.com.filter;

import ch.qos.logback.core.filter.Filter;
import ch.qos.logback.core.spi.FilterReply;

public class CustomDispatcherServletFilter extends Filter<Object> {

    @Override
    public FilterReply decide(Object event) {
        // 이벤트가 Logback의 로그 이벤트일 경우
        if (event instanceof ch.qos.logback.classic.spi.LoggingEvent) {
            String message = ((ch.qos.logback.classic.spi.LoggingEvent) event).getMessage();  // 메세지 내용
            String loggerName = ((ch.qos.logback.classic.spi.LoggingEvent) event).getLoggerName(); // 로거 이름
            
            // 로거 이름 org.springframework.web.servlet.DispatcherServlet일 경우 에러 및 .do 만 로그 출력하기
            if (loggerName != null && message != null) {
            	if ( loggerName.equals("org.springframework.web.servlet.DispatcherServlet") ) {
            		if ( !message.contains("ERROR") && !message.contains("error") && !message.contains("Completed 5") && !message.contains("Completed 4") && !message.contains(".do") ) {
            			return FilterReply.DENY; // 로그 미출력
            		}
            	}
            }
        }

        return FilterReply.NEUTRAL; // 로그 출력
    }
}