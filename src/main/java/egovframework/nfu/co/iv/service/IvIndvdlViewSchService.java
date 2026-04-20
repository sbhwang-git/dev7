package egovframework.nfu.co.iv.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface IvIndvdlViewSchService {
	/**
     * 개인정보처리방침관리 뷰 
     * (사용자들 홈페이지에 출력)
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String selectIndvdlView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model);
    
    /**
     * 저작권신고 뷰 
     * (사용자들 홈페이지에 출력)
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String selectCpyrhtView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model);
    
    /**
     * 저작권신고 뷰 서브페이지
     * (사용자들 홈페이지에 출력)
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String selectCpyrhtSubView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model);
    
    /**
     * 저작권 양식 다운로드
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return List manageList, List menuList, String content
     */
    public void downloadCpyrhtDocFile(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 저작권 지침 전문 다운로드
    *
    * @param request
    * @param response
    * @param commonMap
    * @param model
    * @return List manageList, List menuList, String content
    */
   public void downloadCpyrhtLawFile(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
   
   /**
    * 이메일무단수집 뷰 
    * (사용자들 홈페이지에 출력)
    * @param request
    * @param commonmap
    * @param model
    * @return
    * @
    */
   public String selectEmailView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model);
}
