package egovframework.nfu.co.qr.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.co.qr.service.QrQrspnsSchService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;


/**
 *	Class Name	: QrQrspnsController.java
 *	Description	: 설문응답관리 컨트롤러
 *	Modification Information
 *
 *	수정일		수정자		수정내용
 *	-----------	----------	---------------------------
 *	2017.09  	umy			최초 생성
 *  
 *
 *	@author  umy
 *	@created 2017.09
 *	@version 3.0
 */

@Controller
public class QrQrspnsController  {

	Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonService")
    private CommonService commonService;
    @Resource(name = "qrQrspnsSchService")
    private QrQrspnsSchService qrQrspnsSchService;
    
    /**
     * 설문 응답 리스트 페이지 
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/qr/qrspns/selectQrspnsList.do")
    public String selectQrspnsList(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	return qrQrspnsSchService.selectQrspnsList(sysID,request, response, commonmap, model);
    }
    /**
     * 설문 응답  페이지 (사용자 화면)
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/qr/qrspns/selectQrspnsPage.do")
    public String selectQrspnsPage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	return qrQrspnsSchService.selectQrspnsPage(sysID, request, response, commonmap, model);
    }
    
    /**
  	 * 설문응답 등록
  	 *
  	 * @param request
  	 * @param commonmap
  	 * @param model
  	 * @return
  	 * @
  	 */
  @RequestMapping("/{ctx}/qr/qrspns/insertQrspnsInfo.do")
  	public void insertQrspnsInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model) {
	  qrQrspnsSchService.insertQrspnsInfo(sysID, request, response, commonmap, model);
  }
  
    /**
     * 설문 응답 결과 보기
     *
     * @param request
     * @param commonmap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/qr/qrspns/selectQrspnsResult.do")
    public String selectQrspnsResult(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	return qrQrspnsSchService.selectQrspnsResult( sysID, request, response, commonmap, model);
    }
    
    /**
	 *  결과 엑셀 다운로드
	 *
	 * @param response
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/{ctx}/qr/qrspns/downloadResult.do")
	public void downloadResult(@PathVariable("ctx") String sysID,HttpServletResponse response, HttpServletRequest request, CommonMap commonMap, ModelMap model) {
		qrQrspnsSchService.downloadResult(sysID, request, response, commonMap, model);
	}
	
	/**
	* 설문 응답 결과 보기(사용자화면)
	*
	* @param request
	* @param commonmap
	* @param model
	* @return
	* @
	*/
	@RequestMapping(value="/{ctx}/qr/qrspns/selectQrspnsResultUser.do")
	public String selectQrspnsResultUser(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
		return qrQrspnsSchService.selectQrspnsResultUser(sysID, request, response, commonmap, model);
	}
	
	/**
	* 설문 결과 기타내용 확인
	*
	* @param request
	* @param commonmap
	* @param model
	* @return
	* @
	*/
    @RequestMapping(value="/{ctx}/qr/qrspns/selectQetcList.do")
    public void selectQetcList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) {
    	qrQrspnsSchService.selectQetcList(request, response, commonMap);
    }
}