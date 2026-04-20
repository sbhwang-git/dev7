package egovframework.nfu.co.sp.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.co.sp.service.SPSitemapSchService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class SPSitemapController {
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	@Resource(name = "sPSitemapSchService")
	private SPSitemapSchService sPSitemapSchService;
	
	@RequestMapping(value="/{ctx}/sitemap.do")
	public String sitemapAction(HttpServletRequest request, CommonMap commonMap, @PathVariable("ctx") String sysId, ModelMap model) throws Exception{
		return sPSitemapSchService.sitemapAction(request, commonMap, sysId, model);
	}
}
