package egovframework.nfu.ad.cm.service;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonUtil;

@Service("cmClassMarkSchService")
public class CmClassMarkSchServiceImpl implements CmClassMarkSchService{
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
	private CommonService commonService;
   	
    // 학급즐겨찾기
    public String ClassMarkAction(HttpServletRequest request, HttpServletResponse response, String sysID, ModelMap model)
    		throws Exception {
		model.addAttribute("content", "nfu/sch/ad/cm/jsp/classMark.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    // 학급(홈)
    public String ClassHomeAction(HttpServletRequest request, HttpServletResponse response, String sysID, ModelMap model)
    		throws Exception {
		model.addAttribute("content", "nfu/sch/ad/cm/jsp/classHome.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
}
