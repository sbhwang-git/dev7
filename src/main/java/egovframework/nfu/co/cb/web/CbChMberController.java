package egovframework.nfu.co.cb.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.co.cb.service.CbChMberSchService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class CbChMberController  {

    @Resource(name = "CbChMberSchService")
	private CbChMberSchService cbChMberSchService;
    
    /**
     * 동아리 회원 리스트 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectChMberList.do")
    public String selectChMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cbChMberSchService.selectChMberList(sysID, request, response, commonMap, model);
    }
    
    /**
     * 동아리 반학생 리스트 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectNoChMberList.do")
    public String selectNoChMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cbChMberSchService.selectNoChMberList(sysID, request, response, commonMap, model);
    }
    
    /**
     * 동아리 회원 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectChMberInfo.do")
    public String selectChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cbChMberSchService.selectChMberInfo(sysID, request, response, commonMap, model);
    }
    
    /**
	 * 동아리 회원 가입신청
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cb/clubHmpg/insertChMberInfo.do")
	public void insertChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cbChMberSchService.insertChMberInfo(sysID, request, response, commonMap, model);
	}
	
	/**
	 * 반 학생 동아리 가입 시키기 
	 * ( 동아리 회원 관리 )
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cb/clubHmpg/insertClubMberInfo.do")
	public void insertclubMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cbChMberSchService.insertclubMberInfo(sysID, request, response, commonMap, model);
	}
	
	/**
	 * 동아리 회원 승인여부 수정
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cb/clubHmpg/updateChmConfmAtInfo.do")
	public void updateChmConfmAtInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cbChMberSchService.updateChmConfmAtInfo(sysID, request, response, commonMap, model);
	}
	/**
	 * 동아리 회원 승인거부
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cb/clubHmpg/deleteChMberInfo.do")
	public void deleteChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cbChMberSchService.deleteChMberInfo(sysID, request, response, commonMap, model);
	}
	
	/**
     * 동아리 권한관리 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectChAuthorInfo.do")
    public String selectChAuthorInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cbChMberSchService.selectChAuthorInfo(sysID, request, response, commonMap, model);
    }
	
    /**
	 * 동아리 권한부여
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cb/clubHmpg/updateChAuthorInfo.do")
	public void updateChAuthorInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cbChMberSchService.updateChAuthorInfo(sysID, request, response, commonMap, model);
	}
	
	/**
     * 동아리 회원리스트 조회(권한 부여 목적 사용자페이지)
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectSrchMberList.do")
    public String selectSrchMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	return cbChMberSchService.selectSrchMberList(sysID, request, response, commonMap, model); 
    }
    
    /**
	 * 동아리 관리자 중복검사
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cb/clubHmpg/selectChAdminInfo.do")
	public void selectChAdminInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cbChMberSchService.selectChAdminInfo(sysID, request, response, commonMap, model);
	}
	
}

