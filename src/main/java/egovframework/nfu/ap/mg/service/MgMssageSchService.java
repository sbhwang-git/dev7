package egovframework.nfu.ap.mg.service;

import java.sql.SQLException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface MgMssageSchService {
	
	/**
	 * 쪽지 전송 페이지(홈페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
	 */
	public String mssageInsertPage2(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws SQLException;
	
	/**
	 * 쪽지 전송 페이지(홈페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
	 */
	public String mssageListPage2(HttpServletRequest request, @PathVariable("ctx") String sysID,HttpServletResponse response, CommonMap commonMap, ModelMap model) throws SQLException;
	
	/**
     * 쪽지 쓰기
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
    public void mssageInsert(HttpServletRequest request,  @PathVariable("ctx") String sysID ,HttpServletResponse response, CommonMap commonMap,
            ModelMap model);
    
    /**
     * 쪽지 쓰기
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
    public void mssageDelete(HttpServletRequest request,  @PathVariable("ctx") String sysID ,HttpServletResponse response, CommonMap commonMap,
            ModelMap model);
    
    /**
	 * 쪽지 상세 페이지
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
	 */
	public String mssageInfoPage2(HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysID ,CommonMap commonMap, ModelMap model) throws SQLException;
}
