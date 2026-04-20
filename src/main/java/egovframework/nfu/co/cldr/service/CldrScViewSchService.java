package egovframework.nfu.co.cldr.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface CldrScViewSchService {
	/**
	 * 자체일정관리 뷰 (사용자들 홈페이지에 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	public String webcalList(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonmap, ModelMap model);
	
	/**
	 * 자체일정달력
	 * 
	 * @param model
	 * @param commonMap
	 * @return jsp
	 */		
	public String webScCalendar(CommonMap commonMap, Model model, @PathVariable("ctx") String sysId);
	
	/**
	 * 자체일정 등록 페이지 (사용자들 홈페이지에 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */	
    public String FinsertAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception;
    
    /**
	 * 자체 일정 내용보기 (사용자들 홈페이지에 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
    public String ViewAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception;
    
    /**
	 * 자체 일정 수정화면(사용자들 홈페이지에 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
    public String FmodifyAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception;
}
