package egovframework.nfu.ap.gt.service;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface GtGrtSchService {
	
	/**
     * 인사말 뷰 
     * 각각 해당하는 시스템에 보여질 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public String selectGrtUseView(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException;
	
	/**
     * 인사말 뷰 
     * 각각 해당하는 시스템에 보여질 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public String selectGrtSaveView(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException;
	/**
	 * 인사말 삭제
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @
	 */
	public void deleteGrtInfo(HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException;
	
	
	/**
	 * 인사말 파일 삭제
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return List manageList, List menuList, String content
	 */
	public void deleteGrtFile(CommonMap commonMap) throws IOException, SQLException;
	
	/**
	 * 인사말 수정 페이지(사용자페이지)
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @
	 */
	public String updateUserGrtPage(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException;
	
	/**
	 * 인사말 수정(사용자페이지)
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @
	 */
	public void updateGrtInfo(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException;
	
	/**
	 * 인사말 이미지 파일 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return List manageList, List menuList, String content
	 */
	public void downloadGrtFile(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException;
	
	/**
	 * 인사말 템플릿 조회(미리보기)
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return 
	 */
	public String selectTmplatView(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException;
	
	/**
	 * 인사말 입력페이지
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @
	 */
	public String insertUserGrtPage(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException;
	
	/**
	 * 인사말 입력
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @
	*/
	public void insertUserGrtInfo(String sysID, HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap) throws IOException, SQLException;
	
}
