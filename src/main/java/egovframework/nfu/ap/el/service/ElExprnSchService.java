package egovframework.nfu.ap.el.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface ElExprnSchService {
	/**
	 * 체험학습 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	public String selectHmpgExprnList(HttpServletRequest request,ModelMap model, CommonMap commonMap,String sysID);
	
	/**
	 * 체험학습 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	public String selectExprnReqstInfo(HttpServletRequest request,ModelMap model, CommonMap commonMap ,String sysID);
	
	/**
	 * 체험학습 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	public String exprnReqstViewPage(HttpServletRequest request,HttpServletResponse response,ModelMap model, CommonMap commonMap ,String sysID);
	
    public void selectRentFcltsList(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap);
	
	/**
	 * 체험학습 예약 페이지
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	public String insertExprnReqstPage(HttpServletRequest request,HttpServletResponse response,ModelMap model, CommonMap commonMap ,String sysID);
	
	/**
	 * 신청 추가 
	 */
	public void insertReqstMberInfo(Model model, CommonMap commonMap, HttpServletRequest request, HttpServletResponse response, String sysId);
	
	/**
	 * 승인/취소/삭제
	 */
	public void updateReqstAtInfo(Model model, CommonMap commonMap, HttpServletRequest request, HttpServletResponse response, String sysId);
	
	/**
	 * 나의신청 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	public String selectMberReqstList(HttpServletRequest request,ModelMap model, CommonMap commonMap ,String sysID);
	
	/**
	 * 체험학습 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	public String updateReqstInfoPage(HttpServletRequest request,ModelMap model,HttpServletResponse response, CommonMap commonMap ,String sysID);
	
	/**
	 * 예약수정 
	 */
	public void updateExprnReqstInfo(Model model, CommonMap commonMap, HttpServletRequest request, HttpServletResponse response, String sysId);
	
}
