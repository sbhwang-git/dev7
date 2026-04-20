package egovframework.nfu.ad.cm.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.cm.service.CmClassMarkSchService;

@Controller
public class CmClassMarkController {
	Logger log = Logger.getLogger(this.getClass());
	
   	@Resource(name = "cmClassMarkSchService")
	private CmClassMarkSchService cmClassMarkSchService;
   	
    // 학급즐겨찾기
    @RequestMapping(value="/{ctx}/classMark.do")
    public String ClassMarkAction(HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysID, ModelMap model) throws Exception {
		return cmClassMarkSchService.ClassMarkAction(request, response, sysID, model);
    }
    
    // 학급(홈)
    @RequestMapping(value="/{ctx}/classHome.do")
    public String ClassHomeAction(HttpServletRequest request, HttpServletResponse response, @PathVariable("ctx") String sysID, ModelMap model) throws Exception {
    	return cmClassMarkSchService.ClassHomeAction(request, response, sysID, model);
    }
}
