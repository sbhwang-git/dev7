package egovframework.nfu.co.cv.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface CvChMberSchService {
	/**
     * 학급홈페이지 회원 리스트 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectChMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 학급홈페이지 반 학부모 리스트 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectNoChPaMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    
    /**
     * 학급홈페이지 반학생 리스트 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectNoChMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    
    /**
     * 학급홈페이지 회원 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
	 * 학급홈페이지 회원 가입신청
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	public void insertChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 반 학생 학급홈페이지 가입 시키기 
	 * ( 학급홈페이지 회원 관리 )
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	public void insertClasMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 반 학부모 학급홈페이지 가입 시키기 
	 * ( 학급홈페이지 회원 관리 )
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	public void insertClasPaMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 학급홈페이지 회원 승인여부 수정
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	public void updateChmConfmAtInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 학급홈페이지 회원 승인거부
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	public void deleteChMberInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
     * 학급홈페이지 권한관리 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectChAuthorInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
	 * 학급홈페이지 권한부여
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	public void updateChAuthorInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
     * 학급홈페이지 회원리스트 조회(권한 부여 목적 사용자페이지)
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectSrchMberList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
	 * 학급홈페이지 관리자 중복검사
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	public void selectChAdminInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
   	 * 비밀번호 초기화
   	 * @param request
   	 * @param response
   	 * @param commonMap
   	 * @param model
   	 * @throws Exception
   	 */
    public void initPwd(String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws Exception;
}
