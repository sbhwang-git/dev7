package egovframework.nfu.ad.za.service;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonMap;

@Service("zipcodeApiSchService")
public class ZipcodeApiSchServiceImpl implements ZipcodeApiSchService{
	
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
	private CommonService commonService;
	
	public String ZipcodeApiInfo(HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysID, CommonMap commonmap, ModelMap model) {
		return "/nfu/sch/ad/za/jsp/zipcodeAPI";
	}
   	
}
