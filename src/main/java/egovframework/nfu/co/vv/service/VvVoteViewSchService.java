package egovframework.nfu.co.vv.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface VvVoteViewSchService {

	public String selectVoteViewList(String sysID, HttpServletRequest request, CommonMap commonMap, ModelMap model);

	public String viewVote(String sysID, HttpServletRequest request, CommonMap commonMap, ModelMap model);

	public void voteCompt(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public String selectVoteResult(String sysID, HttpServletRequest request, CommonMap commonMap, ModelMap model);

	public void selectVoteListPagingCount2(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

	public void voteAuthCheck(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);

}
