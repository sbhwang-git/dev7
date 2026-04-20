package egovframework.nfu.ad.cv.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface CvCvplViewSchService {
	public String cvplViewList(HttpServletRequest request, HttpServletResponse response, ModelMap model);
	
	public String guide(HttpServletRequest request, HttpServletResponse response, ModelMap model);
	
	public String passwd(HttpServletRequest request, HttpServletResponse response, ModelMap model);
	
	public String name(HttpServletRequest request, HttpServletResponse response, ModelMap model);
	
	public String birthday(HttpServletRequest request, HttpServletResponse response, ModelMap model);
	
	public String selfCert(HttpServletRequest request, HttpServletResponse response, ModelMap model);
	
	public String other(HttpServletRequest request, HttpServletResponse response, ModelMap model);
	
	public String instt2(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	public String instt(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	public void save(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
	
	public String done(HttpServletRequest request, HttpServletResponse response, ModelMap model);
}
