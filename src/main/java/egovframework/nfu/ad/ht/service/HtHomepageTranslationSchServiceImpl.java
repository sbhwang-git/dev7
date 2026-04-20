package egovframework.nfu.ad.ht.service;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonUtil;

@Service("htHomepageTranslationSchService")
public class HtHomepageTranslationSchServiceImpl implements HtHomepageTranslationSchService{
	Logger log = Logger.getLogger(this.getClass());
	
   	@Resource(name = "commonService")
	private CommonService commonService;
   	
    // 홈페이지 번역
    public String ClassMarkAction(HttpServletRequest request, HttpServletResponse response, String sysID, ModelMap model) throws Exception {
		model.addAttribute("content", "nfu/sch/ad/ht/jsp/homepageTranslation.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
}