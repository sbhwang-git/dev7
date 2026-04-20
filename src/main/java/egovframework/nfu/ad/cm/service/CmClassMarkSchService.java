package egovframework.nfu.ad.cm.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

public interface CmClassMarkSchService {
	public String ClassMarkAction(HttpServletRequest request, HttpServletResponse response, String sysID, ModelMap model) throws Exception;
	
	public String ClassHomeAction(HttpServletRequest request, HttpServletResponse response, String sysID, ModelMap model) throws Exception;
}
