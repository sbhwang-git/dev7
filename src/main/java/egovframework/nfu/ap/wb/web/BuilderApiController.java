package egovframework.nfu.ap.wb.web;

import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.nfu.ap.wb.service.BuilderApiService;
import egovframework.nfu.utlsch.CommonMap;

/**
 * Class Name	: BuilderApiController.java
 * Description	: 웹빌더 관리 컨트롤러 (전자정부 프레임워크 구조)
 * Modification Information
 *
 *	수정일		수정자		수정내용
 *	-----------	----------	---------------------------
 *	2018.10.12  lsm			최초 생성
 *  2025.01.07  변환됨		REST API → 전자정부 구조로 변환
 *
 *	@author  lsm, 변환됨
 *	@created 2018.10, 2025.01
 *	@version 2.0
 */
@Controller
public class BuilderApiController {

	@Resource(name = "BuilderApiService")
	private BuilderApiService builderApiService;
	
	/**
	 * 템플릿 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/{ctx}/builder/info.do", method = RequestMethod.GET)
	@ResponseBody
	public Map<String, Object> getTemplateInfo(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			CommonMap paramMap) {
		String test = sysId;
		
		return builderApiService.getTemplateInfo(sysId, request, response, paramMap);
	}
	
	/**
	 * 템플릿 저장
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/{ctx}/builder/save.do", method = RequestMethod.POST)
	@ResponseBody
	public Map<String, Object> insertTemplateInfo(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			@RequestBody Map<String, Object> requestBody) {
		
			// requestBody를 CommonMap으로 변환
	    	CommonMap paramMap = new CommonMap();
	    	paramMap.putAll(requestBody);
		
		return builderApiService.insertTemplateInfo(sysId, request, response, paramMap);
	}
	
	/**
	 * 템플릿 히스토리 목록 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/{ctx}/builder/hist/list.do", method = RequestMethod.GET)
	@ResponseBody
	public Map<String, Object> getTemplateHistoryList(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			CommonMap paramMap) {
		
		return builderApiService.getTemplateHistoryList(sysId, request, response, paramMap);
	}
	
	/**
	 * 템플릿 히스토리 상세 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/{ctx}/builder/hist/info.do", method = RequestMethod.GET)
	@ResponseBody
	public Map<String, Object> getTemplateHistoryInfo(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			CommonMap paramMap) {
		
		return builderApiService.getTemplateHistoryInfo(sysId, request, response, paramMap);
	}
	
	/**
	 * 게시판 목록 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/{ctx}/builder/bbs/list.do", method = RequestMethod.GET)
	@ResponseBody
	public Map<String, Object> getBbsList(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			CommonMap paramMap) {
		
		return builderApiService.getBbsList(sysId, request, response, paramMap);
	}
	
	/**
	* 게시판 최근 게시물 조회
	*
	* @param sysId 시스템 식별자  
	* @param request HttpServletRequest
	* @param response HttpServletResponse
	* @param paramMap 요청 파라미터
	* @param bbsId 게시판 식별자 (파라미터로 전달)
	* @return Map<String, Object> 응답 데이터
	*/
	@RequestMapping(value = "/{ctx}/builder/recent/bbsList.do", method = RequestMethod.GET)
	@ResponseBody
	public Map<String, Object> getRecentBbsList(
	    @PathVariable("ctx") String sysId,
	    HttpServletRequest request,
	    HttpServletResponse response,
	    CommonMap paramMap) {

	    return builderApiService.getRecentBbsList(sysId, request, response, paramMap);
	}
	
	/**
	 * 포토갤러리 목록 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/{ctx}/builder/gallery/list.do", method = RequestMethod.GET)
	@ResponseBody
	public Map<String, Object> getGalleryList(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			CommonMap paramMap) {
		
		return builderApiService.getGalleryList(sysId, request, response, paramMap);
	}
	
	/**
	 * 포토갤러리 최근 게시물 조회
	 * 
	 * @param bbsId 게시판 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/{ctx}/builder/recent/galleryList.do", method = RequestMethod.GET)
	@ResponseBody
	public Map<String, Object> getGalleryRecent(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			CommonMap paramMap) {
		
		return builderApiService.getGalleryRecent(sysId, request, response, paramMap);
	}
	
	/**
	 * 오늘의 식단 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/{ctx}/builder/diet/info.do", method = RequestMethod.GET)
	@ResponseBody
	public Map<String, Object> getTodayMenu(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			CommonMap paramMap) {
		
		return builderApiService.getTodayMenu(sysId, request, response, paramMap);
	}
	
	/**
	 * 바로가기 링크 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/{ctx}/builder/menu/list.do", method = RequestMethod.GET)
	@ResponseBody
	public Map<String, Object> getQuickLinks(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			CommonMap paramMap) {
		
		return builderApiService.getQuickLinks(sysId, request, response, paramMap);
	}
	
	/**
	 * 팝업 리스트 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/{ctx}/builder/popup/list.do", method = RequestMethod.GET)
	@ResponseBody
	public Map<String, Object> getPopupList(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			CommonMap paramMap) {
		
		return builderApiService.getPopupList(sysId, request, response, paramMap);
	}
	
	/**
	 * 학사일정 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/{ctx}/builder/schdul/list.do", method = RequestMethod.GET)
	@ResponseBody
	public Map<String, Object> getAcademicSchedule(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			CommonMap paramMap) {
		
		return builderApiService.getAcademicSchedule(sysId, request, response, paramMap);
	}
	
	/**
	 * 템플릿 이미지 업로드
	 * 
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/{ctx}/builder/upload/image.do", method = RequestMethod.POST)
	@ResponseBody
	public Map<String, Object> uploadImage(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			CommonMap paramMap) {
		
		return builderApiService.uploadImage(sysId, paramMap, request);
	}
	
	/**
	 * 이미지 목록 조회
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/{ctx}/builder/image/list.do", method = RequestMethod.GET)
	@ResponseBody
	public Map<String, Object> getImageList(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			CommonMap paramMap) {
		
		return builderApiService.getImageList(sysId, request, response, paramMap);
	}
	
	/**
	 * 이미지 삭제
	 * 
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/{ctx}/builder/image/delete.do", method = RequestMethod.POST)
	@ResponseBody
	public Map<String, Object> deleteImage(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			@RequestBody Map<String, Object> requestBody) {
		
			// requestBody를 CommonMap으로 변환
	    	CommonMap paramMap = new CommonMap();
	    	paramMap.putAll(requestBody);
		
		return builderApiService.deleteImage(sysId, request, response, paramMap);
	}
	
	/**
	 * 인기 템플릿 조회
	 * 
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 */
	@RequestMapping(value = "/common/builder/popular/list.do", method = RequestMethod.GET)
	@ResponseBody
	public Map<String, Object> getPopularTemplates(
			HttpServletRequest request,
			CommonMap paramMap) {
		
		return builderApiService.getPopularTemplates(request, paramMap);
	}
	
	
	/**
	 * 퀵메뉴 리스트 조회 (기존 메서드 - 호환성 유지)
	 * 
	 * GlCommonLinkController.java에도 "/{ctx}/gl/link/selectLinkList.do"가 존재
	 * 해당 소스와 return 타입이 달라서 commonQuick.jsp에서 퀵메뉴를 생성하지 못하고 있음; 
	 *
	 * @param sysId 시스템 식별자
	 * @param request HttpServletRequest
	 * @param response HttpServletResponse
	 * @param paramMap 요청 파라미터
	 * @return Map<String, Object> 응답 데이터
	 * @deprecated
	 * GlCommonLinkController.java에도 "/{ctx}/gl/link/selectLinkList.do"가 존재
	 * return 타입이 서로 달라서 commonQuick.jsp에서 퀵메뉴를 생성하지 못하고 있다.
	 * 웹빌더에서 미사용 api로 보여 삭제처리함 -> 사용하는 경우 수정 필요 
	 */
//	@RequestMapping(value = "/{ctx}/gl/link/selectLinkList.do")
//	@ResponseBody
	@Deprecated
	public Map<String, Object> selectLinkList(
			@PathVariable("ctx") String sysId,
			HttpServletRequest request,
			HttpServletResponse response,
			CommonMap paramMap) {
		
		return builderApiService.selectLinkList(sysId, request, response, paramMap);
	}
	
	
	/**
     * 웹빌더 템플릿
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
	@RequestMapping(value="/{ctx}/builderTemplates.do")
	public String builderTemplates(@PathVariable("ctx") String sysId, @RequestParam(required = false) String type, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

		 return builderApiService.builderTemplates(sysId, type, request, response, commonMap, model);
		 
	}
	
}