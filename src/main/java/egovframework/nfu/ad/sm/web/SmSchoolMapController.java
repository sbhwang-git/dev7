package egovframework.nfu.ad.sm.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.sm.service.SmSchoolMapSchService;
import egovframework.nfu.utlsch.CommonMap;

/**
 * Class Name : VbVisitorsBookController.java Description : 방명록 게시판
 */

@Controller
public class SmSchoolMapController {

    Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "smSchoolMapSchService")
    private SmSchoolMapSchService smSchoolMapSchService;


    //사용자에서 사용될 리스트
    @SuppressWarnings("unchecked")
    @RequestMapping(value = "/{ctx}/sm/schoolMap.do")
    public String schoolMapInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,@PathVariable("ctx") String sysID, ModelMap model) throws Exception{
    	    	
    	return smSchoolMapSchService.schoolMapInfo(request, response, paramMap, sysID, model);
    	
    }
    
    /*학교검색 엑셀 다운로드*/
    @RequestMapping(value="/{ctx}/sm/schoolMapExcelDown.do")
    public String fcltyMtStatsExcelDown(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model, @PathVariable("ctx") String sysID) {
    	
    	return smSchoolMapSchService.fcltyMtStatsExcelDown(request, response, paramMap, model, sysID);
    	
    }
}
