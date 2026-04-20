package egovframework.nfu.ad.lm.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface LMLocationMapSchService {

	public String LocationMain(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception;

}
