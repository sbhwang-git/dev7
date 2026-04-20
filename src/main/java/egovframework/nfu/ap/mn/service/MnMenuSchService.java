package egovframework.nfu.ap.mn.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface MnMenuSchService {
	
	/**
	 * 메뉴 접근
	 * @param sysId
	 * @param request
	 * @param response
	 * @param paramMap
	 */
	public void menuAccess(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
}
