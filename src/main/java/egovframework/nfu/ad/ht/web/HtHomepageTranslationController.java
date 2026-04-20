package egovframework.nfu.ad.ht.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.ht.service.HtHomepageTranslationSchService;
import egovframework.nfu.com.service.CommonService;

@Controller
public class HtHomepageTranslationController {
	Logger log = Logger.getLogger(this.getClass());

   	@Resource(name = "commonService")
	private CommonService commonService;
   	@Resource(name = "htHomepageTranslationSchService")
	private HtHomepageTranslationSchService htHomepageTranslationSchService;
   	
    // 홈페이지 번역
    @RequestMapping(value="/{ctx}/homepageTranslation.do")
    public String ClassMarkAction(HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysID, ModelMap model) throws Exception {
    	return htHomepageTranslationSchService.ClassMarkAction(request, response, sysID, model);
    }
    
}
