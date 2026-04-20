package egovframework.nfu.ap.cm.web;

import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ap.cm.service.CmCntntsSchService;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

/**
 *  Class Name  : CmCntntsController.java
 *  Description : 콘텐츠 관리
 *  Modification Information
 *
 *    수정일       수정자       수정내용
 *   -----------   -----------   ---------------------------
 *    2017. 8. 3.     kch     최초 생성
 *
 *
 *  @author kch
 *  @created  2017. 8. 3.
 *  @version 1.0
 */
@Controller
public class CmCntntsController {

	@Resource(name = "commonService")
	CommonService commonService;
	
	@Resource(name = "cmCntntsSchService")
	CmCntntsSchService cmCntntsSchService;
	
	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	
   	@Resource(name = "globalsProperties")
	private Properties globalsProperties;
	
	Logger log = Logger.getLogger(this.getClass());
	
	
	/**
	 * 사이트별 콘텐츠 내용 조회
	 * @param model
	 * @param commonMap
	 * @param sysId
	 * @param request
	 * @return subLayout
	 */
	@RequestMapping(value = "/{ctx}/cm/cntnts/cntntsView.do")
	public String cntntsView(Model model, CommonMap paramMap, @PathVariable("ctx") String sysId, HttpServletRequest request,HttpServletResponse response) {
		return cmCntntsSchService.cntntsView(request, response, paramMap, model, sysId);
	}

	// 사용자페이지 콘텐츠 수정 페이지
	@RequestMapping(value = "/{ctx}/cm/cntnts/updateUserCntntsPage.do")
	public String updateCntntsPageUser(CommonMap paramMap, @PathVariable("ctx") String sysId, Model model, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) {
		return cmCntntsSchService.updateCntntsPageUser(request, sysId, response, commonMap, paramMap, model);
	}	
	
	// 콘텐츠  수정 (사용자페이지)
	@RequestMapping(value = "/{ctx}/cm/cntnts/updateUserCntntsInfo.do")
	public void updateUserCntntsInfo(HttpServletRequest request, @PathVariable("ctx") String sysId, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		cmCntntsSchService.updateUserCntntsInfo(request, sysId, response, commonMap, model);
	}
}