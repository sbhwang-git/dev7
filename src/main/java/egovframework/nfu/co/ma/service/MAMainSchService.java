package egovframework.nfu.co.ma.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.http.ResponseEntity;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface MAMainSchService {
	/**
	 * 데모버전 인덱스
	 * @param request
	 * @param model
	 * @return
	 */
	public String nfuAction(HttpServletRequest request, ModelMap model);
	
	/**
	 * 미사용
	 * @param request
	 * @param model
	 * @return
	 */
	public String indexAction(HttpServletRequest request, ModelMap model);

	public String mainAction(HttpServletRequest request, CommonMap paramMap, @PathVariable("ctx") String sysId, ModelMap model);
	
	/**
	 * 임시컨트롤러
	 * @param request
	 * @param map
	 * @param sysId
	 * @param model
	 * @return
	 * @throws Exception
	 */
	public String subAction(HttpServletRequest request, CommonMap map, @PathVariable("ctx") String sysId, ModelMap model) throws Exception;
	
	/**
	 * 레이어 팝업 조회
	 * @param request
	 * @param response
	 * @param model
	 * @param commonMap
	 */
	public void selectLayerPopupInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap);
	
	public String introAction(HttpServletRequest request, CommonMap paramMap, @PathVariable("ctx") String sysId, ModelMap model);
	
	/**
	 * 온라인 학습
	 * @param request
	 * @param response
	 * @param commonMap
	 * @return
	 * @throws Exception
	 */
    public String online(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws Exception;
    
    /**
     * 온라인 학습
     * @param request
     * @param response
     * @param commonMap
     * @return
     * @throws Exception
     */
    public String online2(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws Exception;

	//학교/기관 현황 엑셀 다운로드
	public String portalExcelDown(HttpServletRequest request, HttpServletResponse response, CommonMap commonmap, ModelMap model) throws Exception;
	/**
	 * 학교/기관 게시물 조회
	 * @param request
	 * @param commonMap
	 * @return
	 */
	public ResponseEntity<?> selectPortalNttList(HttpServletRequest request, CommonMap commonMap) throws Exception;

	/**
	 * 가이드 맵 
	 * @param request
	 * @param sysId 
	 * @param model
	 * @return
	 */
	public String journey(HttpServletRequest request, CommonMap map, String sysId, ModelMap model);

}
