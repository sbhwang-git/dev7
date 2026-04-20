package egovframework.nfu.co.dv.service;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface DvDietViewSchService {
	/**
	 * 식단관리 뷰 (사용자들 홈페이지에 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	public String selectDietCalendarView(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonmap, ModelMap model);
	
	/**
	 * 식단 일정리스트
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	public void selectDvList(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonMap);
	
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
	 * 식단관리 입력 페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public String dietInsertPage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model);
	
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
	 * 식단관리 수정 페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public String dietUpdatePage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model);
	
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
	
	/**
	 * 식단정보 크롤링(각 학교)
	 * @param sysID
	 * @param request
	 * @param response
	 * @param commonmap
	 * @param model
	 * @throws Exception
	 */
	public void dietCrawling(@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonmap, ModelMap model) throws Exception;
	
	/**
	 * 식단정보 크롤링(각 학교) 20190122
	 * @param sysID
	 * @param request
	 * @param response
	 * @param commonmap
	 * @param model
	 * @throws Exception
	 */
	public void newdietCrawling(@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonmap, ModelMap model) throws Exception;
	
	/**
	 * 식단 일괄등록 페이지
	 * 
	 * @param commonMap
	 * @param model
	 * @return
	 * @throws SQLException 
	 * @throws IOException 
	 */
	public String insertAllHistPage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException;
	
	/**
	 * 일괄등록 양식 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return 
	 * @throws SQLException 
	 * @throws IOException 
	 */
	public void dwldAcsForm(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap)
			throws IOException, SQLException;
	
	/**
	 * 일괄 등록
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public void insertHistAllForm(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 식단관리 주별 등록 페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public String dietWeekInsertPage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model);
	
	/**
	 * 식단관리 주별 등록
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void dietWeekInsert(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model);
}
