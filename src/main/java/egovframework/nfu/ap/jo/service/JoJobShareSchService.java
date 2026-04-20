package egovframework.nfu.ap.jo.service;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.multipart.MultipartRequest;

import egovframework.nfu.utlsch.CommonMap;

public interface JoJobShareSchService {
	
	/**
	 * 업무분장리스트보기 (사용자 홈페이지 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	public String selectJobShareView(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException;
	
	
	/**
	 * 브라우저 세팅
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response) throws IOException, SQLException;
	
	
	/**
	 * 업무분장 파일 업로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public List jobFileUpload(HttpServletRequest request, MultipartRequest multipartReq, CommonMap commonMap, Map SSuserInfo) throws IOException, SQLException;
	
	/**
	 * XLSX 파일을 분석
	 * 
	 * @param filePath
	 * @return
	 */
	public List xlsxToList(HttpServletResponse response, String filePath) throws IOException, SQLException;
	
	/**
	 * 업무분장 페이지 관리 화면(사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public String selectUserJobShareList(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException;
	
	/**
	 * 자동 등록 방지 - RSA 키 발급 및 세션 저장
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void insertInit(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException;
	
	/**
	 * 업무분장 일괄등록 페이지(사용자페이지)
	 * 
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public String insertUserAllJobSharePage(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException;
	
	/**
	 * 업무분장 예시파일 다운로드(사용자페이지)
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return List manageList, List menuList, String content
	 */
	public void downloadJobShareUserFile(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws FileNotFoundException;
	
	/**
	 * 일괄 등록(사용자페이지)
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	public void insertUserJobShareAll(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 업무분장타입설정 페이지(사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public String selectUserJobTypePage(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 업무분장 타입(템플릿) 수정(사용자페이지)
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 */
	public void updateUserJobType(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
     * 업무분장 템플릿 미리보기(사용자페이지)
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    public String selectUserJobTypeTmplatView(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
    /**
	 * 업무분장상세보기&수정(사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public String selectUserJobShareInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 직위/성명 수정 (사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void updateUserJobOfcpsInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 담당업무수정
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void updateUserJobChrgInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 담당업무추가등록 (사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void insertUserJobChrgInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 담당업무 삭제 (사용자 페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void deleteUserjobChrgInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 업무분장순서변경페이지 (사용자페이지)
	 * 
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public String selectUserJobShareOrder(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 업무분장 정렬 순서 수정(사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void updateUserJobShareOrdr(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 업무분장 전체 삭제 (사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void deleteUserJobShareInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
	/**
	 * 업무분장등록
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	public void insertUserJobShareInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
}
