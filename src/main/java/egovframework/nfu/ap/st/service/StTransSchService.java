package egovframework.nfu.ap.st.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import egovframework.nfu.utlsch.CommonMap;

public interface StTransSchService {

	public void insertTranslateInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap);

}
