package egovframework.nfu.co.vv.web;


import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.co.vv.service.VvVoteViewSchService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;
/**
 *  Class Name  : VmVoteViewController.java
 *  Description : 투표 뷰(사용자페이지) 컨트롤러
 *
 *    수정일                 수정자                 수정내용
 *   -----------   -----------   ---------------------------
 *   2018.04.03		원용선		 최초생성
 *  @author yswon
 *  @created  2018.03.04
 *  @version 1.0
 */
@Controller
public class VvVoteViewController {
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
    private CommonService commonService;
	@Resource(name = "vvVoteViewSchService")
    private VvVoteViewSchService vvVoteViewSchService;
	
	/**
	 * 투표 리스트 조회(사용자페이지)
	 * @param sysID
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/{ctx}/vv/vote/selectVoteViewList.do")
	public String selectVoteViewList( @PathVariable("ctx") String sysID,HttpServletRequest request, CommonMap commonMap, ModelMap model)  {
		return vvVoteViewSchService.selectVoteViewList(sysID, request, commonMap, model);
	}
	
	/**
	 * 투표 조회 페이지
	 * @param sysID
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/{ctx}/vv/vote/viewVote.do")
	public String viewVote( @PathVariable("ctx") String sysID, HttpServletRequest request, CommonMap commonMap, ModelMap model)  {
		return vvVoteViewSchService.viewVote(sysID, request, commonMap, model);
	}
	
	/**
	 * 투표 하기
	 * @param sysID
	 * @param request
	 * @param commonMap
	 * @param model
	 */
	@RequestMapping(value="/{ctx}/vv/vote/voteCompt.do")
	public void voteCompt( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		vvVoteViewSchService.voteCompt(sysID, request, response, commonMap, model);
	}
	
	/**
	 * 투표결과표시알림창
	 *
	 * @param request 
	 * @param response
	 * @param paramMap
	 * @param model
	 * @return List RSsysList, Map nttsList, Map paramMap
	 */
	@RequestMapping(value="/{ctx}/vv/vote/selectVoteResult.do")
	public String selectVoteResult( @PathVariable("ctx") String sysID, HttpServletRequest request, CommonMap commonMap, ModelMap model) {
		return vvVoteViewSchService.selectVoteResult(sysID, request, commonMap, model);
	}
	
	/**
	 * 투표수 조회
	 */
	 @RequestMapping("/{ctx}/vv/vote/selectVoteListPagingCount2.do")
	public void selectVoteListPagingCount2(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		vvVoteViewSchService.selectVoteListPagingCount2(request, response, commonMap, model);
	}
	
	/**
	 * 투표하기 체크
	 * @param sysID
	 * @param request
	 * @param commonMap
	 * @param model
	 */
	@RequestMapping(value="/{ctx}/vv/vote/voteAuthCheck.do")
	public void voteAuthCheck( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		vvVoteViewSchService.voteAuthCheck(sysID, request, response, commonMap, model);
	} 
	
}
