package egovframework.nfu.ad.ce.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

public interface CeCommonErrorSchService {
	/**
	 * 웹 취약점 필터링 (차단)
	 * @param request
	 * @param response
	 * @param sysID
	 * @return
	 * @throws Exception
	 */
    public String LimitAccessAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID)
    		throws Exception;
    
    /**
     * 접근시스템 필터링 (차단)
     * @param request
     * @param response
     * @param sysID
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/{ctx}/system/limitAccess.do")
    public String LimitSystemAccessAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID)
    		throws Exception;
}
