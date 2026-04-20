package egovframework.nfu.ad.rf.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.nfu.ad.rf.service.RfRentFcltsSchService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class RfRentFcltsController {
	Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "RfRentFcltsSchService")
    private RfRentFcltsSchService rfRentFcltsSchService;
    
    private static final String[] useCrawAuthor = new String[]{"0", "1", "2", "14"};
    
    @RequestMapping(value="/{ctx}/rf/rentfclts/rentFcltsView.do")
    public String rentSchedulView( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {

    	return rfRentFcltsSchService.rentSchedulView(sysID, request, response, commonmap, model);
    }
    
    
    
    @RequestMapping(value="/{ctx}/rf/rentfclts/rentFcltsList.do")
    public String rentFcltsList( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {

    	return rfRentFcltsSchService.rentFcltsList(sysID, request, response, commonmap, model);
    }
    
    
    @RequestMapping(value="/{ctx}/rf/rentfclts/rentFcltsInsertView.do")
    public String rentFcltsInsertView( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {

    	return rfRentFcltsSchService.rentFcltsInsertView(sysID, request, response, commonmap, model);
    }
    
    
    
    @RequestMapping(value="/{ctx}/rf/rentfclts/ajaxRentFcltsList.do")
    public void ajaxSchduList(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {

    	rfRentFcltsSchService.ajaxSchduList(request, response, commonMap);
    }  
    
    
    @RequestMapping(value="/{ctx}/rf/rentfclts/selectRentFcltsList.do")
    public void selectRentFcltsList(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {

    	rfRentFcltsSchService.selectRentFcltsList(request, response, commonMap);
    }  
    
   
    
    
    @RequestMapping(value="/{ctx}/rf/rentfclts/ajaxRentFcltsCnt.do ")
    public void ajaxRentFcltsCnt(@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {

    	rfRentFcltsSchService.ajaxRentFcltsCnt(sysID, request, response, commonMap);
    }    
    
    
    /**
     * 시설물 신청 내역조회(일별)
     * @param request
     * @param response
     * @param commonMap
     */
    @RequestMapping(value="/{ctx}/rf/rentfclts/ajaxRentFcltsDateList.do")
    public void ajaxRentFcltsDateList(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	

    	rfRentFcltsSchService.ajaxRentFcltsDateList(request, response, commonMap);
	}
    
    @RequestMapping(value="/{ctx}/rf/rentfclts/rentFcltsInsertPage.do")
    public String rentFcltsInsertPage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {

	    return rfRentFcltsSchService.rentFcltsInsertPage(sysID, request, response, commonmap, model);
    }
    
    @RequestMapping("/{ctx}/rf/rentfclts/insertRentFcltsInfo.do")
    @ResponseBody
 	public void insertRentFcltsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap,  ModelMap model) {

    	rfRentFcltsSchService.insertRentFcltsInfo(sysID, request, response, commonmap, model);
 	} 
    
    
    
	@RequestMapping("/{ctx}/rf/rentfclts/updateRentInfo.do")
    @ResponseBody
 	public void updateRentInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap,  ModelMap model) {

		rfRentFcltsSchService.updateRentInfo(sysID, request, response, commonmap, model);
 	} 
    
    
    //예약가능한 시간 체크 
    @RequestMapping(value="/{ctx}/rf/rentfclts/ajaxSelectRentTimeCheck.do")
    public void ajaxSelectRentTimeCheck(@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response) {

    	rfRentFcltsSchService.ajaxSelectRentTimeCheck(sysID, request, response);
    }    
    
    
    
	/**
	 *
	 * @param selectType
	 * @param response
	 * @param commonMap
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value="/{ctx}/rf/rentfclts/ajaxSelectYearRentfcltsList.do")
	public void ajaxSelectYearRentfcltsList(@PathVariable("ctx") String sysID,  HttpServletResponse response, CommonMap commonMap) {

		rfRentFcltsSchService.ajaxSelectYearRentfcltsList(sysID, response, commonMap);
	}
	
	
	@RequestMapping(value="/{ctx}/rf/rentfclts/rentFcltsUpdate.do")
    public String rentFcltsUpdate(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {

		return rfRentFcltsSchService.rentFcltsUpdate(sysID, request, response, commonmap, model);
    }
	
	
	@RequestMapping(value="/{ctx}/rf/rentfclts/rentFcltsInfo.do")
    public String rentFcltsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {

		return rfRentFcltsSchService.rentFcltsInfo(sysID, request, response, commonmap, model);
    }
	
	
	 /**
     * 승인 신청 / 승인취소
     * @param request
     * @param response
     * @param commonmap
     * @param model
     */
	@RequestMapping("/{ctx}/rf/rentfclts/updateRentConfm.do")
	public void updateRentConfm(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap,  ModelMap model) {

		rfRentFcltsSchService.updateRentConfm(sysID, request, response, commonmap, model);
	} 
	
	
	@RequestMapping("/{ctx}/rf/rentfclts/deleteRentFcltsInfo.do")
    @ResponseBody
 	public void deleteRentFcltsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap,  ModelMap model) {

		rfRentFcltsSchService.deleteRentFcltsInfo(sysID, request, response, commonmap, model);
 	} 
}
