package egovframework.nfu.co.cb.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface CbChCntntsSchService {
	/**
     * 동아리 게시판 관리 (목록조회)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectChBbsList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 동아리 게시판 조회
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectChBbsInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 동아리 게시판 등록화면
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	public String insertChBbsPage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
     * 동아리 게시판 등록
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	public void insertChBbsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
     * 동아리 게시판 수정화면
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    public String updateChBbsPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 동아리 게시판 수정
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	public void updateBbsInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
     * 동아리 게시판 삭제
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	public void deleteBbsInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
     * 동아리 급훈/학급소개 관리 
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectChIrInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 동아리 급훈/학급소개 뷰 페이지 
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectChIrView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 동아리 급훈/학급소개 입력(수정)
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    public void updateChIrInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
}
