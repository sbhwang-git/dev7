package egovframework.nfu.ap.rm.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ap.rm.service.RmReqstSchService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class RmReqstSchController {

	@Resource(name = "commonService")
	CommonService commonService;
	
	@Resource(name = "rmReqstSchService")
	private RmReqstSchService rmReqstSchService;

	Logger log = Logger.getLogger(this.getClass());

	/**
	 * 온라인 신청 메인 (관리자 시스템[ctx:apple] / 홈페이지[ctx:그 외]) 
	 */
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/rm/reqst/main.do")
	public String mainOnline(Model model, HttpServletRequest request, CommonMap paramMap, @PathVariable("ctx") String sysId) {
		return rmReqstSchService.mainOnline(model, request, paramMap, sysId);
	}
	
	/**
	 * 온라인 신청 등록 페이지
	 */
	@RequestMapping(value = "/{ctx}/rm/reqst/insertPage.do")
	public String insertPage(Model model, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysId) {
		return rmReqstSchService.insertPage(model, request, response, paramMap, sysId);
	}
	
	/**
	 * 온라인 신청 정보 페이지
	 */
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/rm/reqst/viewPage.do")
	public String viewPage(Model model, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysId) {
		return rmReqstSchService.viewPage(model, request, response, paramMap, sysId);
	}
	
	/**
	 * 온라인 신청 수정 페이지
	 */
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/rm/reqst/updatePage.do")
	public String updatePage(Model model, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysId) {
		return rmReqstSchService.updatePage(model, request, response, paramMap, sysId);
	}
	
	/**
	 * 온라인 신청 등록 / 수정 / 삭제
	 */
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/rm/reqst/reqst{type}.do")
	public void reqstModify(Model model, CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId, @PathVariable("type") String type) {
		rmReqstSchService.reqstModify(model, paramMap, request, response, sysId, type);
	}
	
	
	/**
	 * 신청 권한 체크
	 */
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/rm/reqst/insertReqstAuthCheck.do")
	public void insertReqstAuthCheck(Model model, CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId) {
		rmReqstSchService.insertReqstAuthCheck(model, paramMap, request, response, sysId);
	}
	
	/**
	 * 신청 추가 / 복구
	 */
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/rm/reqst/insertReqstMberInfo.do")
	public void insertReqstMberInfo(Model model, CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId) {
		rmReqstSchService.insertReqstMberInfo(model, paramMap, request, response, sysId);
	}
	
	/**
	 * 신청 취소
	 */
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/rm/reqst/deleteReqstMberInfo.do")
	public void deleteReqstMberInfo(Model model, CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId) {
		rmReqstSchService.deleteReqstMberInfo(model, paramMap, request, response, sysId);
	}
	
	/**
	 * 신청 취소 / 복구
	 */
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/rm/reqst/mber{type}.do")
	public void mberModify(Model model, CommonMap paramMap, HttpServletResponse response, @PathVariable("ctx") String sysId, @PathVariable("type") String type) {
		rmReqstSchService.mberModify(model, paramMap, response, sysId, type);
	}	
	
	/**
	 * 신청 현황 페이지
	 */
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/rm/reqst/sttusPage.do")
	public String sttusPage(Model model, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysId) {
		return rmReqstSchService.sttusPage(model, request, response, paramMap, sysId);
	}
	
	/**
	 * 신청 리스트 엑셀 다운로드
	 */
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/rm/reqst/reqstExcelDownload.do")
	public void reqstExcelDownload(HttpServletResponse response, HttpServletRequest request, CommonMap paramMap, @PathVariable("ctx") String sysId) {
		rmReqstSchService.reqstExcelDownload(response, request, paramMap, sysId);
	}
}
