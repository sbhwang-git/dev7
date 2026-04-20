package egovframework.nfu.co.cldr.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface CldrSvViewSchService {
	/**
	 * 일정관리 뷰 (사용자들 홈페이지에 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	public String webSelectSvCalendarView(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonmap, ModelMap model);
	
	/**
	 * 일정수정 페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	public String schdulUpdatePage( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model);
	
	/**
	 * 일정상세보기
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	public String schdulDetailView(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model);

	/**
	 * 일정달력
	 * 
	 * @param model
	 * @param commonMap
	 * @return jsp
	 */		
	public String webSchdulCalendar(CommonMap commonMap, Model model, @PathVariable("ctx") String sysId);
	
	/**
	 * 일정입력페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	public String webSchdulInsertPage( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model);
}
