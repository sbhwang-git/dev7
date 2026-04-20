package egovframework.com.filter;

import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.Enumeration;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;

public class LoggingFilter implements Filter {

    private static final Log logger = LogFactory.getLog(LoggingFilter.class);

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        String uri = req.getRequestURI();

        if (!isStaticResource(uri)) {
            String method = req.getMethod();
            StringBuilder params = new StringBuilder();

            Enumeration<String> paramNames = req.getParameterNames();
            while (paramNames.hasMoreElements()) {
                String name = paramNames.nextElement();
                String value = req.getParameter(name);
                params.append(name).append("=").append(value).append("&");
            }

            if (params.length() > 0) {
                params.setLength(params.length() - 1); // remove trailing &
            }

            logger.debug("[REQ] " + method + " " + uri + (params.length() > 0 ? "?" + params : ""));
        }

        chain.doFilter(request, response);
    }

    private boolean isStaticResource(String uri) {
        return uri.matches(".*\\.(css|js|png|jpg|jpeg|gif|ico|woff2?|ttf|eot|svg)$")
            || uri.startsWith("/css/")
            || uri.startsWith("/js/")
            || uri.startsWith("/images/")
            || uri.startsWith("/font/")
            || uri.startsWith("/ckeditor/")
            || uri.startsWith("/excel/");
    }

    @Override
    public void init(FilterConfig filterConfig) {}

    @Override
    public void destroy() {}
}
