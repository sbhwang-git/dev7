package egovframework.nfu.ad.lm.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.lm.service.LMLocationMapSchService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;


@Controller
public class LMLocationMapController {
	
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name="commonService")
	CommonService commonService;
	@Resource(name="lMLocationMapSchService")
	LMLocationMapSchService lMLocationMapSchService;
	
   	// 오시는길 (공통) 
	@RequestMapping(value = "/{ctx}/lm/location/view.do")
	public String LocationMain(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{
		return lMLocationMapSchService.LocationMain(request, response, commonMap, model, sysID);
	}
}

