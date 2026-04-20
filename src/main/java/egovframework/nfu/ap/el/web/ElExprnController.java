package egovframework.nfu.ap.el.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ap.el.service.ElExprnSchService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class ElExprnController {

	@Resource(name = "elExprnSchService")
	ElExprnSchService elExprnSchService;

	Logger log = Logger.getLogger(this.getClass());
	
	
	/**
	 * 체험학습 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	@RequestMapping("/{ctx}/el/exprn/selectExprnReqstList.do")
	public String selectHmpgExprnList(HttpServletRequest request, ModelMap model, CommonMap commonMap, @PathVariable("ctx") String sysID){
		
		return elExprnSchService.selectHmpgExprnList(request, model, commonMap, sysID);
		
	}
	
	/**
	 * 체험학습 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	@RequestMapping("/{ctx}/el/exprn/selectExprnReqstInfo.do")
	public String selectExprnReqstInfo(HttpServletRequest request, ModelMap model, CommonMap commonMap, @PathVariable("ctx") String sysID){
		
		return elExprnSchService.selectExprnReqstInfo(request, model, commonMap, sysID);
		
	}
	
	/**
	 * 체험학습 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	@RequestMapping("/{ctx}/el/exprn/exprnReqstViewPage.do")
	public String exprnReqstViewPage(HttpServletRequest request,HttpServletResponse response, ModelMap model, CommonMap commonMap ,@PathVariable("ctx") String sysID){
		
		return elExprnSchService.exprnReqstViewPage(request, response, model, commonMap, sysID);
		
	}
	
	@RequestMapping(value="/{ctx}/el/exprn/selectSchdulList.do")
    public void selectRentFcltsList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) {

		elExprnSchService.selectRentFcltsList(request, response, commonMap);
		
    }  
	
	/**
	 * 체험학습 예약 페이지
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	@RequestMapping("/{ctx}/el/exprn/insertExprnReqstPage.do")
	public String insertExprnReqstPage(HttpServletRequest request, HttpServletResponse response, ModelMap model, CommonMap commonMap, @PathVariable("ctx") String sysID){
		
		return elExprnSchService.insertExprnReqstPage(request, response, model, commonMap, sysID);
		
	}
	
	/**
	 * 신청 추가 
	 */
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/el/exprn/insertExprnReqst.do")
	public void insertReqstMberInfo(Model model, CommonMap commonMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId) {
		
		elExprnSchService.insertReqstMberInfo(model, commonMap, request, response, sysId);
		
	}
	
	/**
	 * 승인/취소/삭제
	 */
	@RequestMapping(value = "/{ctx}/el/exprn/updateReqstAtInfo.do")
	public void updateReqstAtInfo(Model model, CommonMap commonMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId) {
		
		elExprnSchService.updateReqstAtInfo(model, commonMap, request, response, sysId);
		
	}
	
	/**
	 * 나의신청 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	@RequestMapping("/{ctx}/el/exprn/selectMberReqstList.do")
	public String selectMberReqstList(HttpServletRequest request, ModelMap model, CommonMap commonMap ,@PathVariable("ctx") String sysID){
		
		return elExprnSchService.selectMberReqstList(request, model, commonMap, sysID);
		
	}

	/**
	 * 체험학습 리스트
	 * @param request
	 * @param model
	 * @param commonMap
	 * @return
	 */
	@RequestMapping("/{ctx}/el/exprn/updateReqstInfoPage.do")
	public String updateReqstInfoPage(HttpServletRequest request, ModelMap model, HttpServletResponse response, CommonMap commonMap, @PathVariable("ctx") String sysID){
		
		return elExprnSchService.updateReqstInfoPage(request, model, response, commonMap, sysID);
		
	}
	
	/**
	 * 예약수정 
	 */
	@RequestMapping(value = "/{ctx}/el/exprn/updateExprnReqstInfo.do")
	public void updateExprnReqstInfo(Model model, CommonMap commonMap, HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysId) {
		
		elExprnSchService.updateExprnReqstInfo(model, commonMap, request, response, sysId);
		
	}
	
}
