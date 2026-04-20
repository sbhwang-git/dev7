package egovframework.nfu.ap.bm.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.nfu.utlsch.CommonMap;

public interface BmBbsSubjectSchService {
    /**
     * 사용자에서 사용될 리스트
     * @param request
     * @param response
     * @param paramMap
     * @param sysID
     * @param model
     * @return
     * @throws Exception
     */
    public String selectUserBbsInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,@PathVariable("ctx") String sysID,
            ModelMap model) throws Exception;
    
    public String selectSubjectFinsert(HttpServletRequest request, HttpServletResponse response,@PathVariable("ctx") String sysID,
            CommonMap commonMap, ModelMap model) throws Exception;
    
	/**
	 * 등록
	 * @param request
	 * @param response
	 * @param sysID
	 * @param commonMap
	 * @param model
	 * @throws Exception
	 */
    @SuppressWarnings("unchecked")
    public void selectSubjectIns(HttpServletRequest request, HttpServletResponse response,@PathVariable("ctx") String sysID,
            CommonMap commonMap, ModelMap model) throws Exception;
    
    /**
     * 단일건 조회
     * @param request
     * @param response
     * @param sysID
     * @param commonMap
     * @param model
     * @return
     * @throws Exception
     */
    @SuppressWarnings("unchecked")
    @RequestMapping(value = "/{ctx}/na/ntt/selectSubjectView.do")
    public String selectSubjectView(HttpServletRequest request, HttpServletResponse response,@PathVariable("ctx") String sysID,
            CommonMap commonMap, ModelMap model) throws Exception;
}
