package egovframework.nfu.co.cv.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.co.cv.service.CvChMberSchService;
import egovframework.nfu.utlsch.CommonMap;


/**
 *	Class Name	: CvChMberController.java
 *	Description	: 학급 홈페이지 회원 관리 컨트롤러
 *	Modification Information
 *
 *	수정일		수정자		수정내용
 *	-----------	----------	---------------------------
 *	2018.02.08.	umy			최초 생성
 *  2018.08.14.	umy			템플릿 추가
 *
 *	@author  umy
 *	@created 2018.02.08.
 *	@version 1.0
 */

@Controller
public class CvChMberController  {

	@Resource(name = "CvChMberSchService")
    private CvChMberSchService cvChMberSchService;
    
    /**
     * 학급홈페이지 회원 리스트 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChMberList.do")
    public String selectChMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChMberSchService.selectChMberList(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 반 학부모 리스트 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectNoChPaMberList.do")
    public String selectNoChPaMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChMberSchService.selectNoChPaMberList(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 반학생 리스트 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectNoChMberList.do")
    public String selectNoChMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChMberSchService.selectNoChMberList(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 회원 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChMberInfo.do")
    public String selectChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChMberSchService.selectChMberInfo(sysID, request, response, commonMap, model);
    }
    
    /**
	 * 학급홈페이지 회원 가입신청
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cv/clashmpg/insertChMberInfo.do")
	public void insertChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cvChMberSchService.insertChMberInfo(sysID, request, response, commonMap, model);
	}
	
	/**
	 * 반 학생 학급홈페이지 가입 시키기 
	 * ( 학급홈페이지 회원 관리 )
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cv/clashmpg/insertClasMberInfo.do")
	public void insertClasMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cvChMberSchService.insertClasMberInfo(sysID, request, response, commonMap, model);
	}
	
	/**
	 * 반 학부모 학급홈페이지 가입 시키기 
	 * ( 학급홈페이지 회원 관리 )
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cv/clashmpg/insertClasPaMberInfo.do")
	public void insertClasPaMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cvChMberSchService.insertClasPaMberInfo(sysID, request, response, commonMap, model);
	}	

	
	/**
	 * 학급홈페이지 회원 승인여부 수정
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cv/clashmpg/updateChmConfmAtInfo.do")
	public void updateChmConfmAtInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cvChMberSchService.updateChmConfmAtInfo(sysID, request, response, commonMap, model);
	}
	/**
	 * 학급홈페이지 회원 승인거부
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cv/clashmpg/deleteChMberInfo.do")
	public void deleteChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cvChMberSchService.deleteChMberInfo(sysID, request, response, commonMap, model);
	}
	
	/**
     * 학급홈페이지 권한관리 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChAuthorInfo.do")
    public String selectChAuthorInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChMberSchService.selectChAuthorInfo(sysID, request, response, commonMap, model);
    }
	
    /**
	 * 학급홈페이지 권한부여
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cv/clashmpg/updateChAuthorInfo.do")
	public void updateChAuthorInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {

		cvChMberSchService.updateChAuthorInfo(sysID, request, response, commonMap, model);
	}
	
	/**
     * 학급홈페이지 회원리스트 조회(권한 부여 목적 사용자페이지)
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectSrchMberList.do")
    public String selectSrchMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChMberSchService.selectSrchMberList(sysID, request, response, commonMap, model);
    }
    
    /**
	 * 학급홈페이지 관리자 중복검사
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cv/clashmpg/selectChAdminInfo.do")
	public void selectChAdminInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cvChMberSchService.selectChAdminInfo(sysID, request, response, commonMap, model);
	}
	
	/**
   	 * 비밀번호 초기화
   	 * @param request
   	 * @param response
   	 * @param commonMap
   	 * @param model
   	 * @throws Exception
   	 */
    @RequestMapping(value="/{ctx}/cv/clashmpg/initPwd.do")
    public void initPwd(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception {
    	cvChMberSchService.initPwd(sysID, request, response, commonMap, model);
    }
	
}

