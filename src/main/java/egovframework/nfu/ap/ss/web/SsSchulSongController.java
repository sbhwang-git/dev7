package egovframework.nfu.ap.ss.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.ap.ss.service.SsSchulSongSchService;
import egovframework.nfu.utlsch.CommonMap;

/**
 *  Class Name  : SsSchulSongController
 *  Description : 교가관리
 *
 *    수정일                 수정자                 수정내용
 *   -----------   -----------   ---------------------------
 *    
 *  @author yswon
 *  @created  2018.07.31
 *  @version 3.0
 */
@Controller
public class SsSchulSongController {

	@Resource(name = "ssSchulSongSchService")
	SsSchulSongSchService ssSchulSongSchService;
	
	Logger log = Logger.getLogger(this.getClass());
	
    
    /**
     * 교가 뷰 
     * 각각 해당하는 시스템에 보여질 페이지
     * @param request
     * @param commonMap
     * @param model
     * @return
     * @
     */
    @RequestMapping(value="/{ctx}/ss/schulSong/selectSchulSongView.do")
    public String selectSchulSongView( @PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
    	
    	return ssSchulSongSchService.selectSchulSongView(sysID, request, response, commonMap, model);
    	
    }
    
    /**
	 * 교가 파일 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return List manageList, List menuList, String content
	 */
	@RequestMapping(value = "/{ctx}/ss/schulSong/downloadSchulSongFile.do")
	public void downloadSchulSongFile(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		ssSchulSongSchService.downloadSchulSongFile(sysID, request, response, commonMap, model);
		
	}
	
}
