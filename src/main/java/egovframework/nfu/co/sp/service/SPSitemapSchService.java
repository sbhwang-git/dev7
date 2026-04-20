package egovframework.nfu.co.sp.service;

import javax.servlet.http.HttpServletRequest;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface SPSitemapSchService {

	public String sitemapAction(HttpServletRequest request, CommonMap commonMap, String sysId, ModelMap model) throws Exception;

}
