package egovframework.nfu.co.dv.web;

import java.io.IOException;
import java.sql.SQLException;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.nfu.co.dv.service.DvDietViewSchService;
import egovframework.nfu.utlsch.CommonMap;

/**
 *	Class Name	: DvDietViewController.java
 *	Description	: 식단관리 뷰 컨트롤러
 *	Modification Information
 *
 *	수정일		수정자		수정내용
 *	-----------	----------	---------------------------
 *	2017.08.01.	umy			최초 생성
 *
 *
 *	@author  umy
 *	@created 2017.08.01
 *	@version 1.0
 */

@Controller
public class DvDietViewController {

	@Resource(name = "DvDietViewSchService")
	private DvDietViewSchService dvDietViewSchService;
	
	/**
	 * 식단관리 뷰 (사용자들 홈페이지에 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/dv/dietView/selectDietCalendarView.do")
	public String selectDietCalendarView(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonmap, ModelMap model) {

		return dvDietViewSchService.selectDietCalendarView(sysID, request, response, commonmap, model);
	}

	/**
	 * 식단 일정리스트
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/dv/dietView/selectDvList.do")
	public void selectDvList(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonMap) {

		dvDietViewSchService.selectDvList(sysID, request, response, commonMap);
	}

	/**
	 * 식단관리 뷰 상세조회 (사용자들 뷰 페이지 )
	 * 
	 * @param request
	 * @param response
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/dv/dietView/selectDietDetailView.do")
	public String selectDietDetailView(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonmap, ModelMap model) {
		
		return dvDietViewSchService.selectDietDetailView(sysID, request, response, commonmap, model);
    }
	
	
	
	/**
	 * 식단관리 입력 페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/dv/dietView/dietInsertPage.do")
	public String dietInsertPage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		
		return dvDietViewSchService.dietInsertPage(sysID, request, response, commonMap, model);
	}

	/**
	 * 식단 입력
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping("/{ctx}/dv/dietView/insertDietInfo.do")
	@ResponseBody
	public void insertDietInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {

		dvDietViewSchService.insertDietInfo(sysID, request, response, commonMap, model);
	}
	
	
	/**
	 * 식단관리 수정 페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/dv/dietView/dietUpdatePage.do")
	public String dietUpdatePage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		
		return dvDietViewSchService.dietUpdatePage(sysID, request, response, commonMap, model);
	}
	
	
	/**
	 * 식단 수정
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping("/{ctx}/dv/dietView/updateDietInfo.do")
	public void updateDietInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {

		dvDietViewSchService.updateDietInfo(sysID, request, response, commonMap, model);
	}
	
	
	/**
	 * 식단 삭제
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/dv/dietView/deleteDietInfo.do")
	public void deleteDietInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		
		dvDietViewSchService.deleteDietInfo(sysID, request, response, commonMap, model);
	}
	
	// 식단정보 크롤링(각 학교)
	@RequestMapping(value = "/{ctx}/dv/dietView/dietCrawling.do")
	public void dietCrawling(@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonmap, ModelMap model) throws Exception {
		
		dvDietViewSchService.dietCrawling(sysID, request, response, commonmap, model);
	}
	
	
	// 식단정보 크롤링(각 학교) 20190122
	@RequestMapping(value = "/{ctx}/dv/dietView/newDietCrawling.do")
	public void newdietCrawling(@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonmap, ModelMap model) throws Exception {
		
		dvDietViewSchService.newdietCrawling(sysID, request, response, commonmap, model);
	}

	/**
	 * 식단 일괄등록 페이지
	 * 
	 * @param commonMap
	 * @param model
	 * @return
	 * @throws SQLException 
	 * @throws IOException 
	 */
	@RequestMapping(value="/{ctx}/dv/diet/insertAllDietPage.do")
	public String insertAllHistPage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException  {
		
		return dvDietViewSchService.insertAllHistPage(sysID, request, response, commonMap, model);
	}
	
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
	@RequestMapping(value = "/{ctx}/dv/diet/dwldDietForm.do")
	public void dwldAcsForm(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap)
			throws IOException, SQLException {

		dvDietViewSchService.dwldAcsForm(paramMap, request, response, commonMap);
	}
	
	/**
	 * 일괄 등록
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	@RequestMapping(value = "/{ctx}/dv/diet/insertDietAllForm.do")
	public void insertHistAllForm(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		dvDietViewSchService.insertHistAllForm(request, response, commonMap, model);
	}

	

	/**
	 * 식단관리 주별 등록 페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/dv/dietView/dietWeekInsertPage.do")
	public String dietWeekInsertPage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		
		return dvDietViewSchService.dietWeekInsertPage(sysID, request, response, commonMap, model);
	}
	
	/**
	 * 식단관리 주별 등록
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping("/{ctx}/dv/dietView/dietWeekInsert.do")
	@ResponseBody
	public void dietWeekInsert(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		
		dvDietViewSchService.dietWeekInsert(sysID, request, response, commonMap, model);
	}
}