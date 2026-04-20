package egovframework.nfu.ad.ce.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

public interface CeCommonLinkSchService {
	// 홈에듀민원서비스(링크)
   	// 공통코드 : HOMEEDULINK 
    public String commonInfoeduAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    // 서비스중단안내
   	// 공통코드 : STOPINFO 
    public String commonServiceStopInfoAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
    
    // 현재자료준비중
   	// 공통코드 : DATAING 
    public String commonDataingAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception;
}
