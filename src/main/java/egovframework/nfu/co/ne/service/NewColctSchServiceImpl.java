package egovframework.nfu.co.ne.service;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;

@Service("newColctSchService")
public class NewColctSchServiceImpl implements NewColctSchService{
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
    private CommonService commonService;
	
    @Resource(name = "globalsProperties")
   	private Properties globalsProperties;
    
    @Resource(name = "commonFileService")
    CommonFileService commonFileService;
	
    /**
	 *홈페이지 모아보기 리스트
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
	 */
    public String selectColctList(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap, String sysID, ModelMap model) throws Exception {

    	paramMap.put("sysId", sysID);
    	paramMap.put("useAt", "Y");
    	// 수집기간 기본 1주일
    	paramMap.put("bbsColctPd", "7");
		paramMap.put("schdulColctPd", "7");
		paramMap.put("dietColctPd", "7");
		
		List bbsList = new ArrayList<>();
		//모아보기 조회
    	List colctMangeList = commonService.selectList("sch_co_colct.selectColctManageList", paramMap.getMap());
    	paramMap.put("search", "search");
    	List searchTypeList = commonService.selectList("sch_co_colct.selectColctGroupList", paramMap.getMap());
    	if(colctMangeList.size()>0){
    	//수집기간 조회
    	Map colctPdInfo  = commonService.selectMap("sch_co_colct.selectColctPdInfo", paramMap.getMap());
    	if(colctPdInfo != null){
    		paramMap.put("bbsColctPd", Integer.parseInt(colctPdInfo.get("bbsColctPd").toString())*7);
    		paramMap.put("schdulColctPd", Integer.parseInt(colctPdInfo.get("schdulColctPd").toString())*7);
    		paramMap.put("dietColctPd", Integer.parseInt(colctPdInfo.get("dietColctPd").toString())*7);
    	}
    	String searchType = AddonUtil.nvlEmpty(""+paramMap.get("searchType"));
    	if(searchType.equals("")){
    		searchType ="all";
    	}
    	
    	for(int i=0; i<colctMangeList.size(); i++){
    		Map colctBbsMap = (Map) colctMangeList.get(i);
    		if(colctBbsMap.get("colctTy").equals("BBS") && (searchType.equals("all") || searchType.equals("BBS")) ){
    			bbsList.add(colctBbsMap.get("bbsId"));
    			paramMap.put("bbsSysId", sysID);
    			paramMap.put("bbsList", bbsList);
    		}else if (colctBbsMap.get("colctTy").equals("DIET") && (searchType.equals("all") || searchType.equals("DIET"))){
    			paramMap.put("dietSysId", sysID);
    		}else if (colctBbsMap.get("colctTy").equals("SCHDUL") && (searchType.equals("all") || searchType.equals("SCHDUL"))){
    			paramMap.put("schdulSysId", sysID);
    		}
    	}
    	
    
    	//게시물 / 일정 /식단 조회
    	Map colctPaging = commonService.selectPageList("sch_co_colct.selectColctList", paramMap.getMap(), 10, request);
    	
    	model.addAttribute("colctPaging", colctPaging);
    	model.addAttribute("searchTypeList",searchTypeList);
     	model.addAttribute("srchMap",paramMap.getMap());
    	}
    	
    	
    	model.addAttribute("content", "nfu/sch/co/ne/colctList.jsp");
        return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
	
	
	public String schdulDetailView(String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
			Map schdulInfo = null;

			try {
					//일정 상세조회
					schdulInfo = commonService.selectMap("sch_sc_schdul.selectSchdulInfo", commonMap.getMap());
					model.addAttribute("mi", request.getAttribute("currMenuId"));
					if ( schdulInfo != null ) {
						
						//일정 내용 체크
						if ( schdulInfo.get("schdulCn") != null ) {
							schdulInfo.put("schdulCn", CommonUtil.getTextareaPrint(schdulInfo.get("schdulCn").toString()) );
						}
						
					}
					model.addAttribute("schdulInfo", schdulInfo);     

			} catch (SQLException | IOException e) {
				CommonLog.debug(e, this.getClass(), "colctSchdulView");
			}
			model.addAttribute("content", "nfu/sch/co/ne/colctSchdulView.jsp");
			model.addAttribute("scMap", commonMap.getMap());
		return  CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}

	
	public String selectDietDetailView(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap, ModelMap model) {
		
			try {
				commonmap.put("sysId", sysID);
				//식단 상세  조회
				Map dietInfo = commonService.selectMap("sch_di_diet.selectDietInfo", commonmap.getMap());
					// fileId(fileGrpKey) NULL 값 처리
					if ( dietInfo == null) {
						 model.addAttribute("fileGrpKey", null);
						 model.addAttribute("dietInfo", dietInfo);
						 
					} else {
						//파일 그룹키 설정
						model.addAttribute("fileGrpKey", dietInfo.get("imageId"));
						commonmap.put("fileGrpKey", dietInfo.get("imageId"));
						
						// 파일 이름 확보를 위한 파일 정보 조회
						List<Map<String, Object>> fileList = commonService.selectList("sch_cmm_file.fileList", commonmap.getMap());
						for ( int i = 0; i < fileList.size(); i++) {
							  String streFileNm = fileList.get(i).get("streFileNm").toString();
							  dietInfo.put("streFileNm", streFileNm);
						}
						//식단내용 체크
						if( dietInfo.get("dietCn") != null ){
							dietInfo.put("dietCn", CommonUtil.getTextareaPrint(dietInfo.get("dietCn").toString()) );
						}
						//원산지 체크	
						if( dietInfo.get("orgplce") != null ){
							dietInfo.put("orgplce", CommonUtil.getTextareaPrint(dietInfo.get("orgplce").toString()) );
						}
					}
				model.addAttribute("dietInfo", dietInfo);
				model.addAttribute("mi", request.getAttribute("currMenuId"));
			

			} catch (IOException e) {
				CommonLog.debug(e, this.getClass(), "colctDietView");
			} catch (SQLException e) {
				CommonLog.debug(e, this.getClass(), "colctDietView");
			}
			model.addAttribute("content", "nfu/sch/co/ne/colctDietView.jsp");
			model.addAttribute("diMap", commonmap.getMap());
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
	
}
