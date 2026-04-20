package egovframework.nfu.ap.st.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ap.st.service.StTransSchService;
import egovframework.nfu.utlsch.CommonMap;

/**
 * Class visit : StVisitController.java
 */
@Controller
public class StTransController {

    @Resource(name = "stTransSchService")
    StTransSchService stTransSchService;
    
    Logger log = Logger.getLogger(this.getClass());


    /**
     *  번역 통계 등록
     *
     */

	@RequestMapping(value="/{ctx}/st/translate/insertTranslateInfo.do")
	public void insertTranslateInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap) {

		stTransSchService.insertTranslateInfo(sysID, request, response, commonMap);
	}

} 
