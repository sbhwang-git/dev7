package egovframework.nfu.co.sm.web;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.co.sm.service.SmMainSchedulSchService;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

/**
 *	Class Name	: ScSchedulController.java
 *	Description	: 일정관리 컨트롤러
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
public class SmMainSchedulController  {

    @Resource(name = "commonService")
    private CommonService commonService;
    @Resource(name = "smMainSchedulSchService")
    private SmMainSchedulSchService smMainSchedulSchService;
    
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;

	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
    /**
	 * 일정관리 홈페이지 목록 리스트
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
     * @throws SQLException 
     * @throws IOException 
	 */
	@RequestMapping("/{ctx}/mainSchedulInfo.do")
	public String mainSchedulInfo(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		return smMainSchedulSchService.mainSchedulInfo(request, sysID, response, commonMap, model);
	}
	
	/**
	 * 
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
     * @throws SQLException 
     * @throws IOException 
	 */
	@RequestMapping("/{ctx}/mainSchedulAllInsert.do")
	public String mainSchedulAllInsert(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		return smMainSchedulSchService.mainSchedulAllInsert(request,  sysID, response, commonMap, model);
	}
	
	/**
	 * 
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
     * @throws SQLException 
     * @throws IOException 
	 */
	@RequestMapping("/{ctx}/mainSchedulPopupCall.do")
	public String mainSchedulPopupCall(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		return smMainSchedulSchService.mainSchedulPopupCall(request, sysID, response, commonMap, model);
	}
	
	
	@RequestMapping("/{ctx}/updateSchdulPopupCall.do")
	public void updateSchdulPopupCall(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		smMainSchedulSchService.updateSchdulPopupCall(request, sysID, response, commonMap, model);
	}
	
	@RequestMapping("/{ctx}/mainSchedul.do")
	public String mainSchedul(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		return smMainSchedulSchService.mainSchedul(request, sysID, response, commonMap, model);
	}
	
	
	@RequestMapping("/{ctx}/mainSchedulDelete.do")
	public void mainSchedulDelete(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		smMainSchedulSchService.mainSchedulDelete(request, sysID, response, commonMap, model);
	}
	
	@RequestMapping("/{ctx}/selectMainClasNm.do")
	public void selectMainClasNm(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		smMainSchedulSchService.selectMainClasNm(request, sysID, response, commonMap, model);
	}
	
	
	
	@RequestMapping("/{ctx}/selectMainWeeks.do")
	public void selectMainWeeks(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		smMainSchedulSchService.selectMainWeeks(request, sysID, response, commonMap, model);
	}
	
	@RequestMapping("/{ctx}/selectMainMaxWeeks.do")
	public void selectMainMaxWeeks(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		smMainSchedulSchService.selectMainMaxWeeks(request, sysID, response, commonMap, model);
	}
	
	
	
	@RequestMapping("/{ctx}/mainSchedulSave.do")
	public void mainSchedulInsert(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		smMainSchedulSchService.mainSchedulInsert(request, sysID, response, commonMap, model);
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
	@RequestMapping(value = "/{ctx}/schduldwldFile.do")
	public void schduldwldFile(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws IOException, SQLException {
		smMainSchedulSchService.schduldwldFile(paramMap, request, response, commonMap);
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
	
	@RequestMapping(value = "/{ctx}/co/schdul/mainSchdulInsertAllForm.do")
	public void mainSchdulinsertAllForm(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model){
		smMainSchedulSchService.mainSchdulinsertAllForm(request, sysID, response, commonMap, model);
	}

	
	/**
	 * 일괄등록 양식 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return 
	 */
	@RequestMapping(value = "/{ctx}/dwldSchdulForm.do")
	public void dwldSchdulForm(CommonMap paramMap,@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws FileNotFoundException {
		smMainSchedulSchService.dwldSchdulForm(paramMap, sysID, request, response, commonMap);
	}
    

}