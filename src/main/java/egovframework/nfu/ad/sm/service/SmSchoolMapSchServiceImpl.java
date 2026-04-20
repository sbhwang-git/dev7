package egovframework.nfu.ad.sm.service;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@Service("smSchoolMapSchService")
public class SmSchoolMapSchServiceImpl implements SmSchoolMapSchService{
	
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
    private CommonService commonService;
	
	private static final String namespace = "sch_sm_school_map.";


	//사용자에서 사용될 리스트
    public String schoolMapInfo(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, String sysID, ModelMap model) throws Exception{
    	    	
        Map<String, Object> userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
        
        if (!(userInfo == null || userInfo.isEmpty())) {
    		if (CommonAuth.hasAdminAuth(userInfo)) {
    			paramMap.put("masterChk", "Y");
    		}
        }
    	
    	if(paramMap.get("searchType1") != null){
    		paramMap.put("bsisInsttCode", paramMap.get("searchType1"));
    	}
    	if(paramMap.get("searchType2") != null){
    		paramMap.put("insttGrad", paramMap.get("searchType2"));
    	}
    	    	
    	model.addAttribute("retMap", paramMap.getMap());
    	
    	List schoolMapList = commonService.selectList(namespace + "schoolMapInfoList", paramMap.getMap());
    	model.addAttribute("schoolMapList",schoolMapList);
    	
    	Map schoolMapCount = commonService.selectMap(namespace + "schoolMapCount", paramMap.getMap());
    	model.addAttribute("schoolMapCount",schoolMapCount);
    	
        model.addAttribute("content", "nfu/sch/ad/sm/jsp/view.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    /*학교검색 엑셀 다운로드*/
    public String fcltyMtStatsExcelDown(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, ModelMap model, String sysID) {
    	
    	if(paramMap.get("searchType1") != null){
    		paramMap.put("bsisInsttCode", paramMap.get("searchType1"));
    	}
    	if(paramMap.get("searchType2") != null){
    		paramMap.put("insttGrad", paramMap.get("searchType2"));
    	}
    	
    	model.addAttribute("retMap", paramMap.getMap());
		try {
			List schoolMapExcel = commonService.selectList(namespace + "schoolMapInfoList", paramMap.getMap());
			model.addAttribute("schoolMapExcel", schoolMapExcel);
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "schoolMapExcel");
		} 
    	
    	return "nfu/sch/ad/sm/jsp/schoolMapExcelDown";
    }
   	
}
