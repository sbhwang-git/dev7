package egovframework.nfu.ad.gl.web;

import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.nfu.ad.gl.service.GlCommonLinkSchService;
import egovframework.nfu.utlsch.CommonMap;

/**
 *	Class Name	: PmLinkController.java
 *	Description	: 퀵메뉴관리 컨트롤러
 *	Modification Information
 *
 *	수정일		수정자		수정내용
 *	-----------	----------	---------------------------
 *	2018.10.12  lsm			최초 생성
 *  
 *
 *	@author  lsm
 *	@created 2018.10
 *	@version 1.0
 */

@Controller
public class GlCommonLinkController {

	@Resource(name = "GlCommonLinkSchService")
	private GlCommonLinkSchService glCommonLinkSchService;
	
    /**
     * 퀵메뉴 리스트 조회 (사용자페이지)
     *
     * @param request
     * @param commonMap
     * @param model
     * @return
     */
    @RequestMapping(value="/{ctx}/gl/link/selectLinkList.do", produces="application/json;charset=UTF-8")
    @ResponseBody
    public List selectLinkList(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model){
    	
        return glCommonLinkSchService.selectLinkList(sysId, request, response, commonMap, model);
    }
    
}
	