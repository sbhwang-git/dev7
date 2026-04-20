package egovframework.nfu.ap.rm.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface RmReqstSchService {
	public String mainOnline(Model model, HttpServletRequest request, CommonMap paramMap, @PathVariable("ctx") String sysId);
	
	public String insertPage(Model model, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysId);
	
	public String viewPage(Model model, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysId);
	
	public String updatePage(Model model, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysId);
	
	public void reqstModify(Model model, CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId, @PathVariable("type") String type);
	
	public void insertReqstAuthCheck(Model model, CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId);
	
	public void insertReqstMberInfo(Model model, CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId);
	
	public void deleteReqstMberInfo(Model model, CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId);
	
	public void mberModify(Model model, CommonMap paramMap, HttpServletResponse response, @PathVariable("ctx") String sysId, @PathVariable("type") String type);
	
	public String sttusPage(Model model, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysId);
	
	public void reqstExcelDownload(HttpServletResponse response, HttpServletRequest request, CommonMap paramMap, @PathVariable("ctx") String sysId);
}
