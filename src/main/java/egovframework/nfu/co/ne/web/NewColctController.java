package egovframework.nfu.co.ne.web;


import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.co.ne.service.NewColctSchService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class NewColctController {

	private static final Logger log = Logger.getLogger(NewColctController.class);	
    
	@Resource(name = "newColctSchService")
    private NewColctSchService newColctSchService;


    /**
	 *홈페이지 모아보기 리스트
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
	 */
	@RequestMapping(value = "/{ctx}/co/col/selectColctList.do")
    public String selectColctList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysID, ModelMap model) throws Exception {

		return newColctSchService.selectColctList(request, response, paramMap, sysID, model);
		
    }
	
	
	@RequestMapping(value="/{ctx}/co/colct/colctSchdulView.do")
	public String schdulDetailView(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		
		return newColctSchService.schdulDetailView(sysID, request, response, commonMap, model);
		
	}

	
	@RequestMapping(value = "/{ctx}/co/colct/colctDietView.do")
	public String selectDietDetailView(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonmap, ModelMap model) {
		
		return newColctSchService.selectDietDetailView(sysID, request, response, commonmap, model);
		
    }
}

