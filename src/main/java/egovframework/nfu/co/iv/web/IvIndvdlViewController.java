package egovframework.nfu.co.iv.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.co.iv.service.IvIndvdlViewSchService;
import egovframework.nfu.utlsch.CommonMap;


/**
 *	Class Name	: IvIndvdlViewController.java
 *	Description : 개인정보처리방침관리,저작권 신고 및 지침, 이메일 무단 수집 거부 뷰 컨트롤러
 *	Modification Information
 *
 *	수정일		수정자		수정내용
 *	-----------	----------	---------------------------
 *	2018.01.03.	umy			최초 생성
 *
 *
 *	@author  umy
 *	@created 2017.11.29.
 *	@version 1.0
 */


@Controller
public class IvIndvdlViewController  {

    @Resource(name = "IvIndvdlViewSchService")
    IvIndvdlViewSchService ivIndvdlViewSchService;
       
    /**
     * 개인정보처리방침관리 뷰 
     * (사용자들 홈페이지에 출력)
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/iv/indvdlView/selectIndvdlView.do")
    public String selectIndvdlView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	
    	return ivIndvdlViewSchService.selectIndvdlView(sysID, request, response, commonmap, model);
    }
    
    /**
     * 저작권신고 뷰 
     * (사용자들 홈페이지에 출력)
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/iv/indvdlView/selectCpyrhtView.do")
    public String selectCpyrhtView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	
    	return ivIndvdlViewSchService.selectCpyrhtView(sysID, request, response, commonmap, model);
    }
    
    /**
     * 저작권신고 뷰 서브페이지
     * (사용자들 홈페이지에 출력)
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/iv/indvdlView/selectCpyrhtSubView.do")
    public String selectCpyrhtSubView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	
    	return ivIndvdlViewSchService.selectCpyrhtSubView(sysID, request, response, commonmap, model);
    }
    
    /**
     * 저작권 양식 다운로드
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return List manageList, List menuList, String content
     */
    @RequestMapping(value="/{ctx}/in/indvdl/downloadCpyrhtDocFile.do")
    public void downloadCpyrhtDocFile(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	ivIndvdlViewSchService.downloadCpyrhtDocFile(sysID, request, response, commonMap, model);	
    }
    
    /**
     * 저작권 지침 전문 다운로드
    *
    * @param request
    * @param response
    * @param commonMap
    * @param model
    * @return List manageList, List menuList, String content
    */
   @RequestMapping(value="/{ctx}/in/indvdl/downloadCpyrhtLawFile.do")
   public void downloadCpyrhtLawFile(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

	   ivIndvdlViewSchService.downloadCpyrhtLawFile(sysID, request, response, commonMap, model);
   }
    
    /**
     * 이메일무단수집 뷰 
     * (사용자들 홈페이지에 출력)
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/iv/indvdlView/selectEmailView.do")
    public String selectEmailView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {

    	return ivIndvdlViewSchService.selectEmailView(sysID, request, response, commonmap, model);
    }
    
}