package egovframework.com.config;

import org.springframework.boot.web.server.MimeMappings;
import org.springframework.boot.web.server.WebServerFactoryCustomizer;
import org.springframework.boot.web.servlet.server.ConfigurableServletWebServerFactory;
import org.springframework.context.annotation.Configuration;

@Configuration
public class MimeMappingConfig implements WebServerFactoryCustomizer<ConfigurableServletWebServerFactory> {

    @Override
    public void customize(ConfigurableServletWebServerFactory factory) {
        MimeMappings mappings = new MimeMappings(MimeMappings.DEFAULT);
        
        mappings.add("xls", "video/mpeg");
        mappings.add("xlsx", "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        mappings.add("doc", "application/vnd.ms-word");
        mappings.add("docx", "application/vnd.openxmlformats-officedocument.wordprocessingml.document");
        mappings.add("ppt", "application/ms-powerpoint");
        mappings.add("hwp", "application/unknown");
        mappings.add("zip", "application/zip");
        mappings.add("pdf", "application/pdf");
        mappings.add("mp3", "audio/mp3");
        mappings.add("wmv", "video/x-msvideo");
        mappings.add("avi", "video/avi");
        mappings.add("mpg", "video/mpeg");
        mappings.add("MPEG", "video/mpeg");
        
        factory.setMimeMappings(mappings);
    }
}