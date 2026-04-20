package egovframework.nfu.ad.ce.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.ce.service.CeCommonLinkSchService;
import egovframework.nfu.com.service.CommonService;

@Controller
public class CeCommonLinkController {
	Logger log = Logger.getLogger(this.getClass());
	
   	@Resource(name = "commonService")
	private CommonService commonService;
   	
   	@Resource(name = "CeCommonLinkSchService")
    private CeCommonLinkSchService ceCommonLinkSchService;
   	

    // 홈에듀민원서비스(링크)
   	// 공통코드 : HOMEEDULINK 
    @RequestMapping(value="/{ctx}/common/infoedu.do")
    public String commonInfoeduAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonLinkSchService.commonInfoeduAction(request, response, sysID, model);
    }
    
    // 서비스중단안내
   	// 공통코드 : STOPINFO 
    @RequestMapping(value="/{ctx}/common/serviceStopInfo.do")
    public String commonServiceStopInfoAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonLinkSchService.commonServiceStopInfoAction(request, response, sysID, model);
    }    
    
    // 현재자료준비중
   	// 공통코드 : DATAING 
    @RequestMapping(value="/{ctx}/common/dataing.do")
    public String commonDataingAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {

    	return ceCommonLinkSchService.commonDataingAction(request, response, sysID, model);
    }        
}
