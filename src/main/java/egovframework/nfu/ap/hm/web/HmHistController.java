/**
 * Class Name   : HmHistController.java
 * Description  : {클래스설명}
 * {영문정보}
 * 
 * 최초작성일 : 2017. 7. 27.
 * 최초작성자 : klic
 * 
 *
 *		수정일			수정자					수정내용
 * ------------- --------- ---------------------------------
 *
 * 
 * 
 *  
 */
package egovframework.nfu.ap.hm.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ap.hm.service.HmHistSchService;
import egovframework.nfu.utlsch.CommonMap;

/**
 * Class Name   : HmHistController.java
 * Description  : 연혁관리
 * {영문정보}
 * 
 * 최초작성일 : 2017. 7. 27.
 * 최초작성자 : klic
 * 
 *
 *		수정일			수정자					수정내용
 * ----------------- ------------ -----------------------------------------
 * 
 * 
 * 
 */

@Controller
public class HmHistController {

	@Resource(name = "hmHistSchService")
	HmHistSchService hmHistSchService;

	Logger log = Logger.getLogger(this.getClass());


	/**
	 * 연혁 조회
	 * 
	 * @param commonMap
	 * @param model
	 * @return
	 */
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/hm/hist/selectHistList.do")
	public String selectHistList(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, Model model, @PathVariable("ctx") String sysId) {
		
		return hmHistSchService.selectHistList(request, response, commonMap, model, sysId);
		
	}

}
