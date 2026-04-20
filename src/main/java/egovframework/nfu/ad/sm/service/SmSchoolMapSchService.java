package egovframework.nfu.ad.sm.service;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import egovframework.nfu.utlsch.CommonMap;

public interface SmSchoolMapSchService {

	//사용자에서 사용될 리스트
    public String schoolMapInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, @PathVariable("ctx") String sysID, ModelMap model) throws Exception;
    
    /*학교검색 엑셀 다운로드*/
    public String fcltyMtStatsExcelDown(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model, @PathVariable("ctx") String sysID);
	
}
