package egovframework.nfu.co.cldr.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface CldrDvViewSchService {
	/**
	 * 식단관리 뷰 (사용자들 홈페이지에 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	public String webSelectDvCalendarView(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonmap, ModelMap model);
	
	/**
	 * 식단달력
	 * 
	 * @param model
	 * @param commonMap
	 * @return jsp
	 */		
	public String webDietCalendar(CommonMap commonMap, Model model, @PathVariable("ctx") String sysId);
	
	/**
	 * 식단입력페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	public String webDietInsertPage( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model);
	
	/**
	 * 식단 입력
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void insertDietInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model);
	
	/**
	 * 식단관리 뷰 상세조회 (사용자들 뷰 페이지 )
	 * 
	 * @param request
	 * @param response
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	public String selectDietDetailView(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonmap, ModelMap model);
	
	/**
	 * 식단관리 수정 페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public String webdietUpdatePage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model);
	
	/**
	 * 식단 일괄등록 페이지
	 * 
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public String webInsertAllDietPage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 식단 수정
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void updateDietInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model);
	
	/**
	 * 식단 삭제
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void deleteDietInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model);
}
