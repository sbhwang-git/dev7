package egovframework.nfu.ap.ss.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface SsSchulSymbolSchService {
	
	/**
	 * 학교상징 조회
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public String selectSchulSymbolInfo(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model);
	
	/**
	 * 학교상징 + 교가 조회
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public String selectSongSymbolInfo(String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model);
	
}
