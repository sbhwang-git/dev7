package egovframework.nfu.co.cv.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.co.cv.service.CvChCntntsSchService;
import egovframework.nfu.utlsch.CommonMap;


/**
 *	Class Name	: CvChCntntsController.java
 *	Description	: 학급 홈페이지 콘텐츠 관리 컨트롤러
 *	Modification Information
 *
 *	수정일		수정자		수정내용
 *	-----------	----------	---------------------------
 *	2018.02.06.	umy			최초 생성
 *  2018.08.14.	umy			템플릿 추가
 *
 *	@author  umy
 *	@created 2018.02.06.
 *	@version 3.0
 */

@Controller
public class CvChCntntsController  {
    
    @Resource(name = "CvChCntntsSchService")
	private CvChCntntsSchService cvChCntntsSchService;
    
    /**   ---- 학급홈페이지 게시판 관리 ----   */
    /**
     * 학급홈페이지 게시판 관리 (목록조회)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChBbsList.do")
    public String selectChBbsList( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChCntntsSchService.selectChBbsList(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 게시판 조회
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChBbsInfo.do")
    public String selectChBbsInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChCntntsSchService.selectChBbsInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 게시판 등록화면
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	@RequestMapping(value="/{ctx}/cv/clashmpg/insertChBbsPage.do")
	public String insertChBbsPage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		return cvChCntntsSchService.insertChBbsPage(sysID, request, response, commonMap, model);
	}
	
    /**
     * 학급홈페이지 게시판 등록
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	@RequestMapping(value="/{ctx}/cv/clashmpg/insertChBbsInfo.do")
	public void insertChBbsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
			
		cvChCntntsSchService.insertChBbsInfo(sysID, request, response, commonMap, model);
	}
	
	/**
     * 학급홈페이지 게시판 수정화면
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/updateChBbsPage.do")
    public String updateChBbsPage( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChCntntsSchService.updateChBbsPage(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 게시판 수정
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	@RequestMapping(value="/{ctx}/cv/clashmpg/updateChBbsInfo.do")
	public void updateBbsInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
			
		cvChCntntsSchService.updateBbsInfo(sysID, request, response, commonMap, model);
	}
	
	/**
     * 학급홈페이지 게시판 삭제
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return Map commonMap
     */
	@RequestMapping(value="/{ctx}/cv/clashmpg/deleteChBbsInfo.do")
	public void deleteBbsInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
			
		cvChCntntsSchService.deleteBbsInfo(sysID, request, response, commonMap, model);
	}
	
	/**   ---- /학급홈페이지 게시판 관리 ----   */
	
    /**
     * 학급홈페이지 급훈/학급소개 관리 
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChIrInfo.do")
    public String selectChIrInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    		
    	return cvChCntntsSchService.selectChIrInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 급훈/학급소개 뷰 페이지 
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChIrView.do")
    public String selectChIrView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	return cvChCntntsSchService.selectChIrView(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 급훈/학급소개 입력(수정)
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/updateChIrInfo.do")
    public void updateChIrInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	cvChCntntsSchService.updateChIrInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 시간표 관리 
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChSchdulInfo.do")
    public String selectChSchdulInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChCntntsSchService.selectChSchdulInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 시간표 뷰 
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChSchdulView.do")
    public String selectChSchdulView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChCntntsSchService.selectChSchdulView(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 시간표 등록
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/insertChSchdulInfo.do")
    public void insertChSchdulInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
		cvChCntntsSchService.insertChSchdulInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 시간표 수정
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/updateChSchdulInfo.do")
    public void updateChSchdulInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	cvChCntntsSchService.updateChSchdulInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 시간표 삭제
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/deleteChSchdulInfo.do")
    public void deleteChSchdulInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	cvChCntntsSchService.deleteChSchdulInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 투표 관리 (조회, 결과보기)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChVoteInfo.do")
    public String selectChVoteInfo( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, 
    		CommonMap commonMap, ModelMap model)  {
    	
    	return cvChCntntsSchService.selectChVoteInfo(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 투표 등록,수정
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/updateChVote.do")
    public void updateChVote(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	cvChCntntsSchService.updateChVote(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 투표 삭제
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/deleteChVote.do")
    public void deleteChVote(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	cvChCntntsSchService.deleteChVote(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 투표 하기
     *
     * @param request
     * @param response
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/voteCompt.do")
    public void voteCompt(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {

    	cvChCntntsSchService.voteCompt(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 투표 뷰 
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChVoteView.do")
    public String selectChVoteView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChCntntsSchService.selectChVoteView(sysID, request, response, commonMap, model);
    }
    
    /**
     * 학급홈페이지 투표 뷰 
     *
     * @param request
     * @param commonMap
     * @param model
     * @return 
     */
    @RequestMapping(value="/{ctx}/cv/clashmpg/selectChVoteInsert.do")
    public String selectChVoteInsert( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
    	
    	return cvChCntntsSchService.selectChVoteInsert(sysID, request, response, commonMap, model);
    }
}