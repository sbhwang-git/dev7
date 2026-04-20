package egovframework.nfu.ad.za.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface ZipcodeApiSchService {

	public String ZipcodeApiInfo(HttpServletRequest request, HttpServletResponse response, String sysID, CommonMap commonmap, ModelMap model);

}
