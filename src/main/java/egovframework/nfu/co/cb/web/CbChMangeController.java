package egovframework.nfu.co.cb.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.co.cb.service.CbChMangeSchService;
import egovframework.nfu.utlsch.CommonMap;


@Controller
public class CbChMangeController  {
	
    @Resource(name = "CbChMangeSchService")
	private CbChMangeSchService cbChMangeSchService;
    
    /**
     * 동아리 기본정보  페이지
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectChInfo.do")
    public String selectChInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cbChMangeSchService.selectChInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 동아리 정보 수정 (사용자페이지)
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/updateChBaseInfo.do")
    public void updateChBaseInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	cbChMangeSchService.updateChBaseInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 동아리 운영관리 페이지
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectChOperPage.do")
    public String selectChOperPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cbChMangeSchService.selectChOperPage(sysID, request, response, commonMap, model);
    }
    
    /**
     * 동아리 운영여부 수정 ( 사용자 페이지 )
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/updateChOperAt.do")
    public void updateChOperAt(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	cbChMangeSchService.updateChOperAt(sysID, request, response, commonMap, model);
    }
    
    /**
     * 동아리 화면관리 조회
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/clubHmpg/selectChScrinInfo.do")
    public String selectChScrinInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cbChMangeSchService.selectChScrinInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 동아리 템플릿 수정
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	@RequestMapping(value="/{ctx}/cb/clubHmpg/updateChTmplatInfo.do")
	public void updateChTmplatInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
			
		cbChMangeSchService.updateChTmplatInfo(sysID, request, response, commonMap, model);
	}
	
	/**
	 * 동아리 메인이미지 수정
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cb/clubHmpg/updateChImgInfo.do")
	public void updateChImgInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cbChMangeSchService.updateChImgInfo(sysID, request, response, commonMap, model);
	}
	
	/**
	 * 동아리 메인이미지 삭제
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cb/clubHmpg/deleteChImgInfo.do")
	public void deleteChImgInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cbChMangeSchService.deleteChImgInfo(sysID, request, response, commonMap, model);
	}
	
	/**
     * 동아리 게시판 위치 수정 ( 게시판 미니리스트 위치 정보 입력 )
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	@RequestMapping(value="/{ctx}/cb/clubHmpg/updateChBbsLoInfo.do")
	public void updateChBbsLoInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cbChMangeSchService.updateChBbsLoInfo(sysID, request, response, commonMap, model);
	}
	
    /**
     * 동아리 폐쇄
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cb/club/deleteViewClubHmpgsInfo.do")
    public void deleteClubHmpgInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	cbChMangeSchService.deleteClubHmpgInfo(sysID, request, response, commonMap, model);
    }
	
	/**
	 * 동아리 백업파일 다운로드
	 *
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param model
	 * @throws InterruptedException 
	 */
	@RequestMapping(value="/{ctx}/cb/club/downViewClubHmpgInfo.do")
	public void downViewClubHmpgInfo( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws InterruptedException {

		cbChMangeSchService.downViewClubHmpgInfo(sysID, request, response, commonMap, model);
	}    
}