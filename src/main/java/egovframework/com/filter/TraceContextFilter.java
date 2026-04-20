package egovframework.com.filter;

import java.io.IOException;

import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.slf4j.MDC;
import org.springframework.web.filter.OncePerRequestFilter;

import io.opentelemetry.api.trace.Span;
import io.opentelemetry.api.trace.Tracer;
import io.opentelemetry.context.Context;

public class TraceContextFilter extends OncePerRequestFilter {

    private final Tracer tracer;

    // 생성자에서 Tracer 주입
    public TraceContextFilter(Tracer tracer) {
        this.tracer = tracer;
    }

    // OncePerRequestFilter의 doFilterInternal 메서드 오버라이드
    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain)
            throws ServletException, IOException {

        // OpenTelemetry Span 생성 (HTTP 요청을 위한 기본 Span)
        Span currentSpan = tracer.spanBuilder("http-request").startSpan();

        // Span을 Context에 바인딩
        Context context = Context.current().with(currentSpan);

        // traceId, spanId를 MDC에 추가 (로그에서 추적할 수 있도록). 헤더에 있으면 헤더값 사용
        String tid = request.getHeader("TID");  // TID를 헤더에서 추출
        String sid = request.getHeader("SID");  // SID를 헤더에서 추출
        if (tid != null) {
            MDC.put("traceId", tid);
            //System.out.println("----- org tid ::: "+ tid);
        } else {
        	MDC.put("traceId", currentSpan.getSpanContext().getTraceId());
        	//System.out.println("===== org traceId ::: "+ currentSpan.getSpanContext().getTraceId());
        }
        if (sid != null) {
            MDC.put("spanId", sid);
            //System.out.println("----- org sid ::: "+ sid);
        } else {
        	MDC.put("spanId", currentSpan.getSpanContext().getSpanId());
        	//System.out.println("===== org spanId ::: "+ currentSpan.getSpanContext().getSpanId());
        }
                
        try {
            // 요청 처리
            filterChain.doFilter(request, response);
        } finally {
            // 요청 처리가 끝난 후, MDC에서 traceId를 제거
            MDC.remove("traceId");
            MDC.remove("spanId");

            // Span 종료 (트레이스 종료)
            currentSpan.end();
        }
    }
}

