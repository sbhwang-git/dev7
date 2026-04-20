package egovframework.nfu.co.ma.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.co.ma.service.MAMainSchService;
import egovframework.nfu.utlsch.CommonMap;

@Controller
public class MAMainController {
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "MAMainSchService")
	private MAMainSchService mAMainSchService;
	
	// 데모버전 인덱스
	@RequestMapping(value="/nfu.do")
	public String nfuAction(HttpServletRequest request, ModelMap model) {
		
		return mAMainSchService.nfuAction(request, model);
	}
	
	// 미사용
	@RequestMapping(value="/index.do")
	public String indexAction(HttpServletRequest request, ModelMap model) {
		
		return mAMainSchService.indexAction(request, model);
	}

	@RequestMapping(value="/{ctx}/main.do")
	public String mainAction(HttpServletRequest request, CommonMap paramMap, @PathVariable("ctx") String sysId, ModelMap model) {
		
		return mAMainSchService.mainAction(request, paramMap, sysId, model);
	}
	
	
	//  임시컨트롤러
	@RequestMapping(value="/{ctx}/sub.do")
	public String subAction(HttpServletRequest request, CommonMap map, @PathVariable("ctx") String sysId, ModelMap model) throws Exception{
			
		return mAMainSchService.subAction(request, map, sysId, model);
	}

	//학교/기관 현황 엑셀 다운로드
	@RequestMapping(value = "/dreameon/excelDown.do")
	public String excelDown(HttpServletRequest request, HttpServletResponse response, CommonMap commonmap, ModelMap model) throws Exception{
		return mAMainSchService.portalExcelDown(request, response, commonmap, model);
	}   
	
	/**
	 * 학교/기관 게시물 조회
	 * @param request
	 * @param commonMap
	 * @return
	 */
	@PostMapping(value = "/dreameon/ntt/selectPortalNttList.do")
	public ResponseEntity<?> selectPortalNttList(HttpServletRequest request, CommonMap commonMap) throws Exception{
		try {
			return mAMainSchService.selectPortalNttList(request, commonMap);
		} catch (NullPointerException e) {
			log.debug(this.getClass().getName() + "[selectPortalNttList] " + e.getClass().getName() + " " + e.getMessage());
		} catch (Exception e) {
			log.debug(this.getClass().getName() + "[selectPortalNttList] " + e.getClass().getName() + " " + e.getMessage());
		}
		return null;
	}
	
	
	
	
	
		
	
	/**
	 * 레이어 팝업 조회
	 * @param request
	 * @param response
	 * @param model
	 * @param commonMap
	 */
	@RequestMapping("/{ctx}/pm/selectLayerPopupInfo.do")
	public void selectLayerPopupInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap){
		
	    mAMainSchService.selectLayerPopupInfo(sysID, request, response, commonMap);
	}
	
	
	@RequestMapping(value = "/{ctx}/intro.do")
	public String introAction(HttpServletRequest request, CommonMap paramMap, @PathVariable("ctx") String sysId, ModelMap model) {

		return mAMainSchService.introAction(request, paramMap, sysId, model);
	}
	  //온라인 학습
    @RequestMapping(value = "/help/online.do")
    public String online(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws Exception {
    	
    	return mAMainSchService.online(request, response, commonMap);
    }
    //온라인 학습
    @RequestMapping(value = "/help/online2.do")
    public String online2(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) throws Exception {
    	
    	return mAMainSchService.online2(request, response, commonMap);
    }
    
	//가이드 맵 
    @RequestMapping(value = "/{ctx}/journey.do")
    public String journey(HttpServletRequest request, @PathVariable("ctx") String sysId, CommonMap paramMap, ModelMap model) throws Exception {
    	if("dreameon".equals(sysId)) {
        	return mAMainSchService.journey(request, paramMap, sysId, model);
    	}else {
			return "redirect:/"+sysId+"/main.do";
    	}
    }
	
}
