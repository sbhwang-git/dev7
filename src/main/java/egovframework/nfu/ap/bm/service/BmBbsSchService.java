package egovframework.nfu.ap.bm.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface BmBbsSchService {
    
    /**
     * 파일 사이즈 저장
     * @param paramMap
     * @param model
     * @param request
     * @param response
     * @return
     */
    public String bbsCapacitySize(CommonMap paramMap, ModelMap model, HttpServletRequest request, HttpServletResponse response);
    
    /**
     * 신고센터 게시판 안내문구 수정
     *
     * @param request
     * @param response
     * @param paramMap
     * @param model
     * @return Map paramMap
     */
    public void updateSttemntInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,
            ModelMap model);
    
    /**
     * 게시판 상세화면 접근
     * @param sysId
     * @param request
     * @param response
     * @param paramMap
     */
 	public void bbsInfoAccess(@PathVariable("ctx") String sysId, HttpServletRequest request, HttpServletResponse response, CommonMap paramMap);
 	
}
