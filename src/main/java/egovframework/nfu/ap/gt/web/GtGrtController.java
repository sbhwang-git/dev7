package egovframework.nfu.ap.gt.web;

import java.io.IOException;
import java.sql.SQLException;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.nfu.ap.gt.service.GtGrtSchService;
import egovframework.nfu.utlsch.CommonMap;


/**
 *  Class Name  : GtGrtController.java
 *  Description : 인사말 관리 컨트롤러
 *  
 *  	수정일		 수정자		          수정내용
 *	-----------	----------	---------------------------
 *	2017.08  	umy			최초 생성            
 *	2018.04		wys			관리자 화면 생성
 *
 * 	@author  umy
 *	@created 2017.08
 *	@version 1.0
 */

@Controller
public class GtGrtController{

	Logger log = Logger.getLogger(this.getClass());
    
    @Resource(name = "gtGrtSchService")
    private GtGrtSchService gtGrtSchService;
    
    
    /**
     * 인사말 뷰 
     * 각각 해당하는 시스템에 보여질 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @throws SQLException 
     * @throws IOException 
     * @
     */
    @RequestMapping(value="/{ctx}/gt/grt/selectGrtView.do")
    public String selectGrtUseView( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException  {
    	
    	return gtGrtSchService.selectGrtUseView(sysID, request, response, model, commonMap);
    	
    }
    
    
    /**
     * 인사말 뷰 
     * 각각 해당하는 시스템에 보여질 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @throws SQLException 
     * @throws IOException 
     * @
     */
    @RequestMapping(value="/{ctx}/gt/grt/selectGrtSaveView.do")
    public String selectGrtSaveView( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException  {
    	
    	return gtGrtSchService.selectGrtSaveView(sysID, request, response, model, commonMap);
    	
    }
    
    
	/**
	 * 인사말 수정 페이지(사용자페이지)
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @throws SQLException 
	 * @throws IOException 
	 * @
	 */
	@RequestMapping(value="/{ctx}/gt/grt/updateUserGrtPage.do")
	public String updateUserGrtPage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model) throws IOException, SQLException  {
		
		return gtGrtSchService.updateUserGrtPage(sysID, request, response, model, commonMap);
		
	}
	
	
	/**
	 * 인사말 수정(사용자페이지)
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @throws SQLException 
	 * @throws IOException 
	 * @
	 */
	@RequestMapping("/{ctx}/gt/grt/updateUserGrtInfo.do")
	public void updateGrtInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		
		gtGrtSchService.updateGrtInfo(sysID, request, response, model, commonMap);
		
	}
	
	
  	/**
	 * 인사말 이미지 파일 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return List manageList, List menuList, String content
  	 * @throws SQLException 
  	 * @throws IOException 
	 */
	@RequestMapping(value = "/{ctx}/gt/grt/downloadUserGrtFile.do")
	public void downloadGrtFile(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		
		gtGrtSchService.downloadGrtFile(sysID, request, response, model, commonMap);
		
	}
	
	
  	/**
	 * 인사말 템플릿 조회(미리보기)
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return 
  	 * @throws SQLException 
  	 * @throws IOException 
	 */
	@RequestMapping(value="/{ctx}/ap/grt/selectUserGrtTmplatView.do")
	public String selectTmplatView(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException  {
		
		return gtGrtSchService.selectTmplatView(sysID, request, response, model, commonMap);
		
	}
	
	
	/**
	 * 인사말 입력페이지
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @throws SQLException 
	 * @throws IOException 
	 * @
	 */
	@RequestMapping(value="/{ctx}/gt/grt/insertUserGrtPage.do")
	public String insertUserGrtPage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model) throws IOException, SQLException  {
		
		return gtGrtSchService.insertUserGrtPage(sysID, request, response, model, commonMap);
		
	}
	
	
	/**
	 * 인사말 입력
	 *
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return
	 * @throws SQLException 
	 * @throws IOException 
	 * @
	*/
	@RequestMapping("/{ctx}/gt/grt/insertUserGrtInfo.do")
	@ResponseBody
	public void insertUserGrtInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model) throws IOException, SQLException {
		
		gtGrtSchService.insertUserGrtInfo(sysID, request, response, model, commonMap);
			
	}
}