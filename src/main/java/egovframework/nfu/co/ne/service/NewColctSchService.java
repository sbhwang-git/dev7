package egovframework.nfu.co.ne.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface NewColctSchService {
	
	/**
	 *홈페이지 모아보기 리스트
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
	 */
    public String selectColctList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, String sysID, ModelMap model) throws Exception;
	
	public String schdulDetailView(String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model);

	public String selectDietDetailView(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap, ModelMap model);
	
}
