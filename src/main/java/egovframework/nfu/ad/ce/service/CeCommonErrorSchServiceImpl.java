package egovframework.nfu.ad.ce.service;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.ad.ce.web.CeCommonErrorController;
import egovframework.nfu.com.service.CommonService;

@Service("CeCommonErrorSchService")
public class CeCommonErrorSchServiceImpl extends EgovAbstractServiceImpl implements CeCommonErrorSchService {
	Logger log = Logger.getLogger(this.getClass());
	
   	@Resource(name = "commonService")
	private CommonService commonService;
   	
   	public String LimitAccessAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID)
    		throws Exception {
   		CeCommonErrorController.htmlPrint(response, "올바른 접근이 아닙니다.");
    	return null;
    }
   	
   	public String LimitSystemAccessAction(HttpServletRequest request, HttpServletResponse response
    		, @PathVariable("ctx") String sysID)
    		throws Exception {
   		CeCommonErrorController.htmlPrint(response, "올바른 관리페이지 접근이 아닙니다.");
    	return null;
    }
}
