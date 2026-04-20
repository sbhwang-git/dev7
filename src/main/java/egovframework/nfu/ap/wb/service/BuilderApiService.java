package egovframework.nfu.ap.wb.service;

import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

/**
 * 웹빌더 관리 서비스 인터페이스
 * 
 * @author 변환됨
 * @since 2025.01.07
 * @version 1.0
 */
public interface BuilderApiService {
	
	/**
	 * 템플릿 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> getTemplateInfo(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	/**
	 * 템플릿 저장
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 */
	public Map<String, Object> insertTemplateInfo(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	/**
	 * 템플릿 히스토리 목록 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> getTemplateHistoryList(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	/**
	 * 템플릿 히스토리 상세 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> getTemplateHistoryInfo(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	/**
	 * 게시판 목록 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> getBbsList(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	/**
	 * 게시판 최근 게시물 조회
	 * 
	 * @param bbsId 게시판 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> getRecentBbsList(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	/**
	 * 포토갤러리 목록 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> getGalleryList(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	/**
	 * 포토갤러리 최근 게시물 조회
	 * 
	 * @param bbsId 게시판 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> getGalleryRecent(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	/**
	 * 오늘의 식단 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> getTodayMenu(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	/**
	 * 바로가기 링크 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> getQuickLinks(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	/**
	 * 팝업 리스트 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> getPopupList(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	/**
	 * 학사일정 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> getAcademicSchedule(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	/**
	 * 템플릿 이미지 업로드
	 * 
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> uploadImage(String sysId, CommonMap paramMap, HttpServletRequest request);
	
	/**
	 * 이미지 목록 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> getImageList(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	/**
	 * 이미지 삭제
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> deleteImage(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	/**
	 * 인기 템플릿 조회
	 * 
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> getPopularTemplates(HttpServletRequest request, CommonMap paramMap);
	
	/**
	 * 퀵메뉴 리스트 조회 (기존 메서드 - 호환성 유지)
	 *
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	public Map<String, Object> selectLinkList(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
	
	
	/**
     * 웹빌더 템플릿
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String builderTemplates(String sysId, String type, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
}