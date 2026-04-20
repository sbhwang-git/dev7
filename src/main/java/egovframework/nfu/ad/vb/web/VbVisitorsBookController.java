package egovframework.nfu.ad.vb.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ad.vb.service.VbVisitorsBookSchService;
import egovframework.nfu.utlsch.CommonMap;

/**
 * Class Name : VbVisitorsBookController.java Description : 방명록 게시판
 */

@Controller
public class VbVisitorsBookController {

    Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "vbVisitorsBookSchService")
    private VbVisitorsBookSchService vbVisitorsBookSchService;


    //사용자에서 사용될 리스트
    @SuppressWarnings("unchecked")
    @RequestMapping(value = "/{ctx}/vb/visitorsbookList.do")
    public String selectUserBbsInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysID,
            ModelMap model) throws Exception{
        
    	return vbVisitorsBookSchService.selectUserBbsInfo(request, response, paramMap, sysID, model);
    	
    }



    //업데이트& 삭제
    @SuppressWarnings("unchecked")
    @RequestMapping(value = "/{ctx}/vb/visitorsbookUpDel.do")
    public void UpdateAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model, @PathVariable("ctx") String sysID) throws Exception{

    	vbVisitorsBookSchService.UpdateAction(request, response, commonMap, model, sysID);
    	
    }

    //등록
    @SuppressWarnings("unchecked")
    @RequestMapping(value = "/{ctx}/vb/visitorsbookIns.do")
    public void InsertAction(HttpServletRequest request, HttpServletResponse response,
            CommonMap commonMap, ModelMap model,@PathVariable("ctx") String sysID) throws Exception{

    	vbVisitorsBookSchService.InsertAction(request, response, commonMap, model, sysID);
    	
    }

}
