package egovframework.nfu.ap.bm.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ap.bm.service.BmBbsSchService;
import egovframework.nfu.utlsch.CommonMap;

/**
 * Class Name : BmBbsController.java
 * Description : 게시판관리 컨트롤러 
 * Modification
 * Information
 * 수정일 		    수정자 		    수정내용
 * ----------- ---------- ---------------------------
 * 2017.10.17. jjs 		    최초 생성 
 * 2017.10.26. jjs 		    확장컬럼 관리기능 추가
 *  
 * @author jjs
 * @created 2017.10.17.
 * @version 1.1
 */

@Controller
public class BmBbsController {
    
    @Resource(name = "BmBbsSchService")
	private BmBbsSchService bmBbsSchService;

    // 파일 사이즈 저장
    @RequestMapping(value = "/{ctx}/na/ntt/bbsCapacitySize.do")
    public String bbsCapacitySize(CommonMap paramMap, ModelMap model, HttpServletRequest request, HttpServletResponse response) {

        return bmBbsSchService.bbsCapacitySize(paramMap, model, request, response);
    }
    
    /**
     * 신고센터 게시판 안내문구 수정
     *
     * @param request
     * @param response
     * @param paramMap
     * @param model
     * @return Map paramMap
     */
    @RequestMapping(value = "/{ctx}/bm/bbs/updateSttemnt.do")
    public void updateSttemntInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
            ModelMap model) {

        bmBbsSchService.updateSttemntInfo(request, response, paramMap, model);
    }

	// 게시판 상세화면 접근
	@RequestMapping(value = "/{ctx}/bm/bbs/bbsInfoAccess.do")
	public void bbsInfoAccess(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap) {
		
		bmBbsSchService.bbsInfoAccess(sysId, request, response, paramMap);
	}	
	
}
