package egovframework.nfu.ap.bm.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ap.bm.service.BmBbsSubjectSchService;
import egovframework.nfu.com.service.CommonSchService;
import egovframework.nfu.utlsch.CommonMap;

/**
 * Class Name : BmBbsSubjectController.java Description : 주제게시판 관리
 */

@Controller
public class BmBbsSubjectController {

    Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonSchService")
    private CommonSchService commonSchService;
    
    @Resource(name = "BmBbsSubjectSchService")
	private BmBbsSubjectSchService bmBbsSubjectSchService;

    //사용자에서 사용될 리스트
    @RequestMapping(value = "/{ctx}/na/ntt/subjectNttList.do")
    public String selectUserBbsInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,@PathVariable("ctx") String sysID,
            ModelMap model) throws Exception{

    	return bmBbsSubjectSchService.selectUserBbsInfo(request, response, paramMap, sysID, model);
    }
    
    @RequestMapping(value = "/{ctx}/na/ntt/selectSubjectFinsert.do")
    public String selectSubjectFinsert(HttpServletRequest request, HttpServletResponse response,@PathVariable("ctx") String sysID,
            CommonMap commonMap, ModelMap model) throws Exception{

    	return bmBbsSubjectSchService.selectSubjectFinsert(request, response, sysID, commonMap, model);
    }
    
  //등록
    @RequestMapping(value = "/{ctx}/bm/bbs/selectSubjectIns.do")
    public void selectSubjectIns(HttpServletRequest request, HttpServletResponse response,@PathVariable("ctx") String sysID,
            CommonMap commonMap, ModelMap model) throws Exception{

    	bmBbsSubjectSchService.selectSubjectIns(request, response, sysID, commonMap, model);
    }
    
    //단일건 조회
    @RequestMapping(value = "/{ctx}/na/ntt/selectSubjectView.do")
    public String selectSubjectView(HttpServletRequest request, HttpServletResponse response,@PathVariable("ctx") String sysID,
            CommonMap commonMap, ModelMap model) throws Exception{

        return bmBbsSubjectSchService.selectSubjectView(request, response, sysID, commonMap, model);

    }

}
