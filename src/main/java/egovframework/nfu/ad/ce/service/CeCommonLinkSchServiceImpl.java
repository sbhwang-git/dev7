package egovframework.nfu.ad.ce.service;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonUtil;

@Service("CeCommonLinkSchService")
public class CeCommonLinkSchServiceImpl extends EgovAbstractServiceImpl implements CeCommonLinkSchService {
	Logger log = Logger.getLogger(this.getClass());
	
   	@Resource(name = "commonService")
	private CommonService commonService;
   	
   	public String commonInfoeduAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/homeeduLink.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
   	
   	public String commonServiceStopInfoAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/serviceStopInfo.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
   	
   	public String commonDataingAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID, ModelMap model)
    		throws Exception {
		model.addAttribute("content", "nfu/sch/ad/ce/jsp/dataing.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }  
}
