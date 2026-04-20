package egovframework.nfu.ap.er.service;

import java.io.FileNotFoundException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.utlsch.CommonMap;

public interface ErEtrmtSchService {
	
	/**
     * 신청안내페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String selectErView(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
 
	/**
     * 보고서 첨부파일 등록 페이지
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public String reportInsertPage(String sysId , HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
 
 	/**
     * 보고서 첨부파일 등록
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public void reportInsert(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysId);
	
	/**
	 * 보고서 파일 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return List manageList, List menuList, String content
	 */
    public void fileDownload(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response) throws FileNotFoundException;
 
    /**
     * 신청 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String etrmtInsertPage(String sysId , HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 신청등록
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public void etrmtInsert(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysId);
	
	/**
     * 신청 리스트 페이지 
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String manageListPage(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 신청 리스트 페이지 
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String etrmtMyListPage(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 수정 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    public String etrmtUpdatePage(String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 신청수정
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public void etrmtUpdate(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysId);
	
	/**
     * 신청삭제
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public void deleteEtrmtInfo(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysId);
	
	/**
     * 조회 페이지
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/er/etrmt/etrmtInfoPage.do")
    public String etrmtInfoPage( String sysId , HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
    
    /**
     * 신청삭제
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public void etrmtConfmAtUpdate(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model,String sysId);
	
	/**
     * 보고서 제출
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	public void etrmtReportInsert(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, String sysId);
	
}
