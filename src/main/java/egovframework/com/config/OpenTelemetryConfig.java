package egovframework.com.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import io.opentelemetry.api.trace.Tracer;
import io.opentelemetry.exporter.logging.LoggingSpanExporter;  // Logging Exporter 사용
import io.opentelemetry.sdk.trace.SdkTracerProvider;
import io.opentelemetry.sdk.trace.export.BatchSpanProcessor;
import io.opentelemetry.sdk.trace.export.SpanExporter;

@Configuration
public class OpenTelemetryConfig {

    @Bean
    public Tracer tracer() {
        // Logging Exporter 생성
        SpanExporter loggingExporter = LoggingSpanExporter.create(); // Span을 로그로 출력
        
        // Span Processor 설정 (Batch로 내보내기)
        BatchSpanProcessor spanProcessor = BatchSpanProcessor.builder(loggingExporter).build();
        
        // TracerProvider 설정
        SdkTracerProvider tracerProvider = SdkTracerProvider.builder()
            .addSpanProcessor(spanProcessor)
            .build();
        
        // Tracer 생성
        return tracerProvider.get("my-application-tracer");
    }
}
