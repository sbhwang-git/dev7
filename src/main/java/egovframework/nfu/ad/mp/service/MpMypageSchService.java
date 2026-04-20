package egovframework.nfu.ad.mp.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface MpMypageSchService {

	// 작성게시물 리스트 조회
    public String selectMyNttList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, String sysID, ModelMap model) throws Exception;
    
    // 메뉴 스크랩 리스트 조회
    public String selectMenuScrpList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID);
    
    // 메뉴 스크랩 정보 등록
    public void insertMenuScrpInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID);
    
	// 메뉴 스크랩 정보 삭제
    public void deleteMenuScrpInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID);
	
    // 게시물 스크랩 리스트 조회
    public String selectNttScrpList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID);
    
    // 게시물 스크랩 정보 등록
    public void insertNttScrpInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID);
    
	// 게시물 스크랩 정보 삭제
    public void deleteNttScrpInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID);
    
    // 나의 댓글 리스트 조회
    public String selectMyAnswerList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID);
    
    // 나의 예약 내역 조회
    public String selectMyRsvList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysID) throws Exception;
}
