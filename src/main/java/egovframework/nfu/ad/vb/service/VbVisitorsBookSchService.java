package egovframework.nfu.ad.vb.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface VbVisitorsBookSchService {

	//사용자에서 사용될 리스트
    public String selectUserBbsInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap,@PathVariable("ctx") String sysID, ModelMap model) throws Exception;

    //업데이트& 삭제
    public void UpdateAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model,@PathVariable("ctx") String sysID) throws Exception;

    //등록
    public void InsertAction(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model,@PathVariable("ctx") String sysID) throws Exception;
	
}
