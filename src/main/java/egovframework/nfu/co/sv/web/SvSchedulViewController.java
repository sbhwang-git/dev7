package egovframework.nfu.co.sv.web;

import java.io.FileNotFoundException;
import java.text.ParseException;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.co.sv.service.SvSchedulViewSchService;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;




/**
 *	Class Name	: SvSchedulViewController.java
 *	Description	: 일정관리 뷰 컨트롤러
 *	Modification Information
 *
 *	수정일		수정자		수정내용
 *	-----------	----------	---------------------------
 *	2017.08.01.	umy			최초 생성
 *
 *
 *	@author  umy
 *	@created 2017.08.01
 *	@version 3.0
 */


@Controller
public class SvSchedulViewController  {

	@Resource(name = "commonService")
	private CommonService commonService;

	@Resource(name = "svSchedulViewSchService")
	private SvSchedulViewSchService svSchedulViewSchService;
	
	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;

	/**
	 * 일정달력보기 
	 * (사용자들 홈페이지에 출력)
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	@RequestMapping(value="/{ctx}/sv/schdulView/schdulCalendarView.do")
	public String schdulCalendarView( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
		return svSchedulViewSchService.schdulCalendarView(sysID, request, response, commonMap, model);
	}

	/**
	 * 일정 리스트 불러오기(달력)
	 * (사용자들 홈페이지에 출력)
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */

	@RequestMapping(value="/{ctx}/sv/schdulView/selectSvList.do")
	public void selectSvList(@PathVariable("ctx") String sysID,HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
		svSchedulViewSchService.selectSvList(sysID, request, response, commonMap);
	}

	/**
	 * 일정 리스트 호출 ( 위젯 )
	 * (사용자들 홈페이지에 출력)
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */

	@RequestMapping(value="/{ctx}/sv/schdulView/selectWidgSvList.do")
	public void selectWidgSvList(@PathVariable("ctx") String sysID,HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
		svSchedulViewSchService.selectWidgSvList(sysID,request, response, commonMap);
	}
	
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
	@RequestMapping(value="/{ctx}/sv/schdulView/schdulDetailView.do")
	public String schdulDetailView(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
		return svSchedulViewSchService.schdulDetailView(sysID, request, response, commonMap, model);
	}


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
	@RequestMapping(value="/{ctx}/sv/schdulView/schdulInsertPage.do")
	public String schdulInsertPage( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
		return svSchedulViewSchService.schdulInsertPage(sysID, request, response, commonMap, model);
	}


	/**
	 * 등록하기
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @throws ParseException 
	 * @
	 */
	@RequestMapping("/{ctx}/sv/schdulView/insertSchdulInfo.do")
	public void insertSchdulInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,  ModelMap model) throws ParseException {
		svSchedulViewSchService.insertSchdulInfo(sysID, request, response, commonMap, model);
	} 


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
	@RequestMapping(value="/{ctx}/sv/schdulView/schdulUpdatePage.do")
	public String schdulUpdatePage( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
		return svSchedulViewSchService.schdulUpdatePage(sysID, request, response, commonMap, model);
	}




	/**
	 * 수정하기
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	@RequestMapping("/{ctx}/sv/schdulView/updateSchdulInfo.do")
	public void updateSchdulInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		svSchedulViewSchService.updateSchdulInfo(sysID, request, response, commonMap, model);
	} 

	/**
	 * 삭제하기
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	@RequestMapping("/{ctx}/sv/schdulView/deleteSchdulInfo.do")
	public void deleteSchdulInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,  ModelMap model) {
		svSchedulViewSchService.deleteSchdulInfo(sysID, request, response, commonMap, model);
	} 


	/**
	 * 일정 크롤링 기능
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	@RequestMapping(value="/{ctx}/sv/schdulView/schdulCrawling.do")
	public void schdulCrawling(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model) throws Exception {
		svSchedulViewSchService.schdulCrawling(sysID, request, response, commonMap, model);
	}


	/**
	 * 일정 크롤링 기능 20190122
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	@RequestMapping(value="/{ctx}/sv/schdulView/newSchdulCrawling.do")
	public void newSchdulCrawling(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model) throws Exception {
		svSchedulViewSchService.newSchdulCrawling(sysID, request, response, commonMap, model);
	}

	@RequestMapping(value="/sample1/crawling.do")
	public String schdulCrawling(HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model) throws Exception {
		return svSchedulViewSchService.schdulCrawling(request, response, commonMap, model);
	}
	
	/**
	 * 엑셀 업로드 페이지
	 *
	 * @param commonMap
	 * @param model
	 * @param response
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{ctx}/sv/schdulView/excelUploadPage.do")
	public String excelUploadPage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response ,CommonMap commonMap, ModelMap model) {
		return svSchedulViewSchService.excelUploadPage(sysID, request, response, commonMap, model);
		
	}
	
	/**
	 *  샘플 엑셀파일 다운
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
	 */
	@RequestMapping(value = "/{ctx}/sv/schdulView/samepleExcelDownload.do")
	public void samepleExcelDownload(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response) throws FileNotFoundException {
		svSchedulViewSchService.samepleExcelDownload(request, response, paramMap);
	}
	
	/**
  	 * 엑셀 등록
  	 *
  	 * @param request
  	 * @param commonmap
  	 * @param model
  	 * @return
  	 * @
  	 */
	@RequestMapping(value="/{ctx}/sv/schdulView/insertCalendarUpload.do")
	public void insertCalendarUpload(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		svSchedulViewSchService.insertCalendarUpload(sysID,request, response, commonMap, model);
  	}
}