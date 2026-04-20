package egovframework.nfu.co.cb.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface CbChMangeSchService {
	/**
     * 동아리 기본정보  페이지
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectChInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 동아리 정보 수정 (사용자페이지)
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    public void updateChBaseInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 동아리 운영관리 페이지
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectChOperPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 동아리 운영여부 수정 ( 사용자 페이지 )
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    public void updateChOperAt(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 동아리 화면관리 조회
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectChScrinInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 동아리 템플릿 수정
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	public void updateChTmplatInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 동아리 메인이미지 수정
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	public void updateChImgInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 동아리 메인이미지 삭제
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	public void deleteChImgInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
     * 동아리 게시판 위치 수정 ( 게시판 미니리스트 위치 정보 입력 )
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	public void updateChBbsLoInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
     * 동아리 폐쇄
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    public void deleteClubHmpgInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
	 * 동아리 백업파일 다운로드
	 *
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param model
	 * @throws InterruptedException 
	 */
	public void downViewClubHmpgInfo( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws InterruptedException;
}
