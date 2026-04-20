package egovframework.nfu.co.cb.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.co.cb.service.CbChCntntsSchService;
import egovframework.nfu.utlsch.CommonMap;


@Controller
public class CbChCntntsController  {
	
    @Resource(name = "CbChCntntsSchService")
	private CbChCntntsSchService cbChCntntsSchService;
    
    /**   ---- 동아리 게시판 관리 ----   */
    /**
     * 동아리 게시판 관리 (목록조회)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectChBbsList.do")
    public String selectChBbsList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cbChCntntsSchService.selectChBbsList(sysID, request, response, commonMap, model);
    }
    
    /**
     * 동아리 게시판 조회
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectChBbsInfo.do")
    public String selectChBbsInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cbChCntntsSchService.selectChBbsInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 동아리 게시판 등록화면
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	@RequestMapping(value="/{ctx}/cb/clubHmpg/insertChBbsPage.do")
	public String insertChBbsPage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		return cbChCntntsSchService.insertChBbsPage(sysID, request, response, commonMap, model);
	}
	
    /**
     * 동아리 게시판 등록
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	@RequestMapping(value="/{ctx}/cb/clubHmpg/insertChBbsInfo.do")
	public void insertChBbsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
			
		cbChCntntsSchService.insertChBbsInfo(sysID, request, response, commonMap, model);
	}
	
	/**
     * 동아리 게시판 수정화면
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/updateChBbsPage.do")
    public String updateChBbsPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cbChCntntsSchService.updateChBbsPage(sysID, request, response, commonMap, model);
    }
    
    /**
     * 동아리 게시판 수정
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	@RequestMapping(value="/{ctx}/cb/clubHmpg/updateChBbsInfo.do")
	public void updateBbsInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
			
		cbChCntntsSchService.updateBbsInfo(sysID, request, response, commonMap, model);
	}
	
	/**
     * 동아리 게시판 삭제
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	@RequestMapping(value="/{ctx}/cb/clubHmpg/deleteChBbsInfo.do")
	public void deleteBbsInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
			
		cbChCntntsSchService.deleteBbsInfo(sysID, request, response, commonMap, model);
	}
	
	/**   ---- /동아리 게시판 관리 ----   */
	
    /**
     * 동아리 급훈/학급소개 관리 
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectChIrInfo.do")
    public String selectChIrInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    		
    		return cbChCntntsSchService.selectChIrInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 동아리 급훈/학급소개 뷰 페이지 
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectChIrView.do")
    public String selectChIrView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	return cbChCntntsSchService.selectChIrView(sysID, request, response, commonMap, model);
    }
    
    /**
     * 동아리 급훈/학급소개 입력(수정)
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/updateChIrInfo.do")
    public void updateChIrInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	cbChCntntsSchService.updateChIrInfo(sysID, request, response, commonMap, model);
    }
}