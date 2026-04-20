package egovframework.nfu.ap.ss.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;

import egovframework.nfu.utlsch.CommonMap;

public interface SsSchulSongSchService {
    
    /**
     * 교가 뷰 
     * 각각 해당하는 시스템에 보여질 페이지
     * @param request
     * @param commonMap
     * @param model
     * @return
     * @
     */
    public String selectSchulSongView(String sysID,HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model);
	
    /**
	 * 교가 파일 다운로드
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return List manageList, List menuList, String content
	 */
	public void downloadSchulSongFile(String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model);
	
}
