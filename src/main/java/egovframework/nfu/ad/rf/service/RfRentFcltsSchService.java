package egovframework.nfu.ad.rf.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface RfRentFcltsSchService {
	
	public String rentSchedulView( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model);
	
	public String rentFcltsList( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model);
	
	public String rentFcltsInsertView( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model);
	
	public void ajaxSchduList(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap);
	
	public void selectRentFcltsList(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap);
	
	public void ajaxRentFcltsCnt(@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonMap);
	
	/**
     * 시설물 신청 내역조회(일별)
     * @param request
     * @param response
     * @param commonMap
     */
    public void ajaxRentFcltsDateList(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap);
    
    public String rentFcltsInsertPage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model);
    
    public void insertRentFcltsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap,  ModelMap model);
    
    public void updateRentInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap,  ModelMap model);
    
    /**
     * 예약가능한 시간 체크
     * @param sysID
     * @param request
     * @param response
     */
    public void ajaxSelectRentTimeCheck(@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response);
    
    /**
	 *
	 * @param selectType
	 * @param response
	 * @param commonMap
	 * @return
	 * @throws Exception
	 */
	public void ajaxSelectYearRentfcltsList(@PathVariable("ctx") String sysID,  HttpServletResponse response, CommonMap commonMap);
	
	public String rentFcltsUpdate(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model);
	
	public String rentFcltsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model);
	
	/**
     * 승인 신청 / 승인취소
     * @param request
     * @param response
     * @param commonmap
     * @param model
     */
	public void updateRentConfm(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap,  ModelMap model);
	
	public void deleteRentFcltsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap,  ModelMap model);
}
