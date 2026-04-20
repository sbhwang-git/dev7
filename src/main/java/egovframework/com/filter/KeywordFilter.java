package egovframework.com.filter;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;

public class KeywordFilter implements Filter {
	
	private static Logger log = Logger.getLogger(KeywordFilter.class);

	private List<String> blockedKeywords = new ArrayList<>();

	@Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;

        Map<String, String[]> paramMap = req.getParameterMap();
        for (Map.Entry<String, String[]> entry : paramMap.entrySet()) {
            for (String value : entry.getValue()) {
                String normalized = value.toLowerCase().replaceAll("\\s+", "");
                for (String keyword : blockedKeywords) {
                    if (normalized.contains(keyword)) {
                        ((HttpServletResponse) response).sendError(403, "금지된 키워드가 포함되어 있습니다.");
                        return;
                    }
                }
            }
        }

        chain.doFilter(request, response);
    }

	@Override
	public void init(FilterConfig filterConfig) throws ServletException {
		InputStream inputStream = null;
		try {
			inputStream = getClass().getClassLoader().getResourceAsStream("blockedKeywords.txt");
	        if (inputStream == null) {
	            throw new FileNotFoundException("blockedKeywords.txt not found in resources.");
	        }

//	        BufferedReader reader = new BufferedReader(new InputStreamReader(inputStream, "UTF-8"));
//	        blockedKeywords = reader.lines()
//	            .flatMap(line -> Arrays.stream(line.split("\\|")))  // ← 여기만 바꿈
//	            .map(String::toLowerCase)
//	            .map(String::trim)
//	            .filter(s -> !s.isEmpty())
//	            .distinct()
//	            .collect(Collectors.toList());
//
//	        reader.close();
		}catch(IOException e) {
			throw new ServletException("금지 키워드 파일 읽기 실패", e);
		}finally {
			if (inputStream != null) {
				try {
					inputStream.close();
				} catch (IOException e) {
					log.debug("KeywordFilter[init] IOException : " + e.getMessage());
				}
			}
		}
	}

	@Override
	public void destroy() {}
	
	
}
