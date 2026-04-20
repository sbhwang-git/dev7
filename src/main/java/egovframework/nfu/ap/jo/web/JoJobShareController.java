package egovframework.nfu.ap.jo.web;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.multipart.MultipartRequest;

import egovframework.nfu.ap.jo.service.JoJobShareSchService;
import egovframework.nfu.utlsch.CommonMap;

/**
 * Class Name : JoJobShareController.java Description : 업무분장관리 컨트롤러 업무분장보기 업무분장
 * 등록/수정/삭제
 * 
 * 수정일 수정자 수정내용 ----------- ---------- --------------------------- 2017.06 umy
 * 최초 생성 2018.07 yswon 수정 2018.07 umy 수정
 *
 * @author umy
 * @created 2017.06
 * @version 3.0
 */

@Controller
public class JoJobShareController {

	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "joJobShareSchService")
	private JoJobShareSchService joJobShareSchService;


	/**
	 * 업무분장리스트보기 (사용자 홈페이지 출력)
	 * 
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 * @throws SQLException 
	 * @throws IOException 
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/selectJobShareView.do")
	public String selectJobShareView(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException {

		return joJobShareSchService.selectJobShareView(sysID, request, response, model, commonMap);
		
	}

	
	/**
	 * 브라우저 세팅
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @throws SQLException 
	 */
	public void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response)
			throws IOException, SQLException {

		joJobShareSchService.setDisposition(filename, request, response);

	}
	
	/**
	 * 업무분장 파일 업로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @throws SQLException 
	 * @throws IOException 
	 */
	public List jobFileUpload(HttpServletRequest request, MultipartRequest multipartReq, CommonMap commonMap, Map SSuserInfo) throws IOException, SQLException {
		
		return joJobShareSchService.jobFileUpload(request, multipartReq, commonMap, SSuserInfo);

	}

	/**
	 * XLSX 파일을 분석
	 * 
	 * @param filePath
	 * @return
	 * @throws SQLException 
	 * @throws IOException 
	 */
	public List xlsxToList(HttpServletResponse response, String filePath) throws IOException, SQLException {

		return joJobShareSchService.xlsxToList(response, filePath);
		
	}
	
	/**
	 * 업무분장 페이지 관리 화면(사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 * @throws SQLException 
	 * @throws IOException 
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/selectUserJobShareList.do")
	public String selectUserJobShareList(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws IOException, SQLException {
		
		return joJobShareSchService.selectUserJobShareList(sysID, request, response, commonMap, model);

	}
	
	/**
	 * 자동 등록 방지 - RSA 키 발급 및 세션 저장
	 * @param sysID
	 * @param request
	 * @throws Exception
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/insertInit.do")
	public void insertInit(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws IOException, SQLException {
		
		joJobShareSchService.insertInit(sysID, request, response, commonMap, model);

	}
	
	
	/**
	 * 업무분장 일괄등록 페이지(사용자페이지)
	 * 
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @throws SQLException 
	 * @throws IOException 
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/insertUserAllJobSharePage.do")
	public String insertUserAllJobSharePage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) throws IOException, SQLException {
		
		return joJobShareSchService.insertUserAllJobSharePage(sysID, request, response, commonMap, model);
		
	}
	
	/**
	 * 업무분장 예시파일 다운로드(사용자페이지)
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return List manageList, List menuList, String content
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/downloadUserJobShareFile.do")
	public void downloadJobShareUserFile(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,	ModelMap model) 
			throws FileNotFoundException {
		
		joJobShareSchService.downloadJobShareUserFile(sysID, request, response, commonMap, model);
		
	}
	
	/**
	 * 일괄 등록(사용자페이지)
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/insertUserJobShareAll.do")
	public void insertUserJobShareAll(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {

		joJobShareSchService.insertUserJobShareAll(sysID, request, response, commonMap, model);
		
	}
	
	/**
	 * 업무분장타입설정 페이지(사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/selectUserJobTypePage.do")
	public String selectUserJobTypePage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {

		return joJobShareSchService.selectUserJobTypePage(sysID, request, response, commonMap, model);
		
	}
	
	/**
	 * 업무분장 타입(템플릿) 수정(사용자페이지)
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 */
	@RequestMapping(value="/{ctx}/jo/jobshare/updateUserJobType.do")
	public void updateUserJobType(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {

		joJobShareSchService.updateUserJobType(sysID, request, response, commonMap, model);
		
	}
	
	/**
     * 업무분장 템플릿 미리보기(사용자페이지)
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/jo/jobshare/selectUserJobTypeTmplatView.do")
    public String selectUserJobTypeTmplatView(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		
    	return joJobShareSchService.selectUserJobTypeTmplatView(sysID, request, response, commonMap, model);
    	
    }
    
	/**
	 * 업무분장상세보기&수정(사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/selectUserJobShareInfo.do")
	public String selectUserJobShareInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {

		return joJobShareSchService.selectUserJobShareInfo(sysID, request, response, commonMap, model);
	}
	
	/**
	 * 직위/성명 수정 (사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/updateUserJobOfcpsInfo.do")
	public void updateUserJobOfcpsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		
		joJobShareSchService.updateUserJobOfcpsInfo(sysID, request, response, commonMap, model);
		
	}

	/**
	 * 담당업무수정
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/updateUserJobChrgInfo.do")
	public void updateUserJobChrgInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		
		joJobShareSchService.updateUserJobOfcpsInfo(sysID, request, response, commonMap, model);
		
	}
	
	/**
	 * 담당업무추가등록 (사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/insertUserJobChrgInfo.do")
	public void insertUserJobChrgInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {

		joJobShareSchService.insertUserJobChrgInfo(sysID, request, response, commonMap, model);
		
	}
	
	/**
	 * 담당업무 삭제 (사용자 페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/deleteUserjobChrgInfo.do")
	public void deleteUserjobChrgInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		
		joJobShareSchService.deleteUserjobChrgInfo(sysID, request, response, commonMap, model);
		
	}
	
	/**
	 * 업무분장순서변경페이지 (사용자페이지)
	 * 
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/selectUserJobShareOrder.do")
	public String selectUserJobShareOrder(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {

		return joJobShareSchService.selectUserJobShareOrder(sysID, request, response, commonMap, model);
		
	}
	
	/**
	 * 업무분장 정렬 순서 수정(사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/updateUserJobShareOrdr.do")
	public void updateUserJobShareOrdr(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		
		joJobShareSchService.updateUserJobShareOrdr(sysID, request, response, commonMap, model);
		
	}
	
	/**
	 * 업무분장 전체 삭제 (사용자페이지)
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/deleteUserJobShareInfo.do")
	public void deleteUserJobShareInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		
		joJobShareSchService.deleteUserJobShareInfo(sysID, request, response, commonMap, model);
		
	}
	
	/**
	 * 업무분장등록
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/jo/jobshare/insertUserJobShareInfo.do")
	public void insertUserJobShareInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {

		joJobShareSchService.insertUserJobShareInfo(sysID, request, response, commonMap, model);
		
	}
}