package egovframework.nfu.ap.cm.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface CmCntntsSchService {

	public String cntntsView(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, Model model, String sysId);

	public String updateCntntsPageUser(HttpServletRequest request, String sysId, HttpServletResponse response, CommonMap commonMap, CommonMap paramMap, Model model);

	public void updateUserCntntsInfo(HttpServletRequest request, String sysId, HttpServletResponse response, CommonMap commonMap, ModelMap model);

}
