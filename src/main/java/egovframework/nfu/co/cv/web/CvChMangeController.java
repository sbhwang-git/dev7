package egovframework.nfu.co.cv.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.co.cv.service.CvChMangeSchService;
import egovframework.nfu.utlsch.CommonMap;


/**
 *	Class Name	: CvChMangeController.java
 *	Description	: 학급홈페이지관리 (사용자페이지) 컨트롤러
 *	Modification Information
 *
 *	수정일		수정자		수정내용
 *	-----------	----------	---------------------------
 *	2018.02.06.	umy			최초 생성
 *  2018.08.14.	umy			템플릿 추가
 *
 *	@author  umy
 *	@created 2018.02.06
 *	@version 3.0
 */

@Controller
public class CvChMangeController  {
	
    @Resource(name = "CvChMangeSchService")
    CvChMangeSchService cvChMangeSchService;
    
    /**
     * 학급홈페이지 기본정보  페이지
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChInfo.do")
    public String selectChInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChMangeSchService.selectChInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 정보 수정 (사용자페이지)
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/updateChBaseInfo.do")
    public void updateChBaseInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
	    cvChMangeSchService.updateChBaseInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 운영관리 페이지
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChOperPage.do")
    public String selectChOperPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChMangeSchService.selectChOperPage(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 운영여부 수정 ( 사용자 페이지 )
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/updateChOperAt.do")
    public void updateChOperAt(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	cvChMangeSchService.updateChOperAt(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 화면관리 조회
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChScrinInfo.do")
    public String selectChScrinInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChMangeSchService.selectChScrinInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 템플릿 수정
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	@RequestMapping(value="/{ctx}/cv/clashmpg/updateChTmplatInfo.do")
	public void updateChTmplatInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
			
		cvChMangeSchService.updateChTmplatInfo(sysID, request, response, commonMap, model);
	}
	
	/**
	 * 학급홈페이지 메인이미지 수정
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cv/clashmpg/updateChImgInfo.do")
	public void updateChImgInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cvChMangeSchService.updateChImgInfo(sysID, request, response, commonMap, model);
	}
	
	/**
	 * 학급홈페이지 메인이미지 삭제
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return Map commonMap
	 */
	@RequestMapping(value="/{ctx}/cv/clashmpg/deleteChImgInfo.do")
	public void deleteChImgInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cvChMangeSchService.deleteChImgInfo(sysID, request, response, commonMap, model);
	}
	
	/**
     * 학급홈페이지 게시판 위치 수정 ( 게시판 미니리스트 위치 정보 입력 )
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	@RequestMapping(value="/{ctx}/cv/clashmpg/updateChBbsLoInfo.do")
	public void updateChBbsLoInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		cvChMangeSchService.updateChBbsLoInfo(sysID, request, response, commonMap, model);
	}
	
    /**
     * 학급홈페이지 폐쇄
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cl/clas/deleteViewClasHmpgsInfo.do")
    public void deleteClasHmpgInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	cvChMangeSchService.deleteClasHmpgInfo(sysID, request, response, commonMap, model);
    }
	
	/**
	 * 학급홈페이지 백업파일 다운로드
	 *
	 * @param request
	 * @param response
	 * @param paramMap
	 * @param model
	 * @throws InterruptedException 
	 */
	@RequestMapping(value="/{ctx}/cl/clas/downViewClasHmpgInfo.do")
	public void downViewClasHmpgInfo( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws InterruptedException {

		cvChMangeSchService.downViewClasHmpgInfo(sysID, request, response, commonMap, model);
	}
	 
}