package egovframework.nfu.co.dv.service;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.net.HttpURLConnection;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.URL;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.apache.poi.ss.usermodel.BorderStyle;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.DateUtil;
import org.apache.poi.ss.usermodel.Font;
import org.apache.poi.ss.usermodel.HorizontalAlignment;
import org.apache.poi.ss.usermodel.VerticalAlignment;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.egovframe.rte.psl.dataaccess.util.EgovMap;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.multipart.MultipartRequest;

import com.google.gson.Gson;

import egovframework.com.cmm.service.GlobalsConfigMap;
import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonHoliday;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonMenuAccess;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

@Service("DvDietViewSchService")
public class DvDietViewSchServiceImpl extends EgovAbstractServiceImpl implements DvDietViewSchService {
	/* 크롤링 기능 사용권한
	 *  - 추가해야 될 권한이 있는 경우, 아래 전역변수에 삽입하여야 한다.
	 * AUTHOR_CODE,			AUTHOR_NM
	 * 0					총관리자
	 * 1					홈페이지 관리자
	 * 2					홈페이지 운영자
	 * 11					온라인신청 관리자
	 * 12					식단 관리자
	 */
	private final String[] useCrawAuthor = new String[]{"0", "1", "2", "11", "12"};
	
	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
	private CommonService commonService;

	@Resource(name = "commonFileService")
	CommonFileService commonFileService;

	@Resource(name = "globalsProperties")
	private Properties globalsProperties;
	
	@Autowired
	private CommonMenuAccess commonMenuAccess;
	
	private static String accessMenuTy = "DIET";
	
	public String selectDietCalendarView(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonmap, ModelMap model) {

		try {
	    	Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
	    	Map<String, Object> appleInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			
	    	// 메뉴 아이디 호출
	    	model.addAttribute("mi", request.getAttribute("currMenuId"));
	    	String str = "0,1,2,11,12,13";
	    	String item[] = str.split(",");
	    	boolean isAuth = false;
	    	
			// 메뉴 접근권한 체크
	    	if (!commonMenuAccess.menuAccessCheck(request, commonmap, sysID, accessMenuTy)) {
				return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");
				
			} else {
				
		    	/*사용가능한 권한 체크*/
		    	if (loginInfo != null) {
			    	if(item.length > 0){
			    		for(int i=0; i<item.length; i++){
			    			if((appleInfo !=null && CommonAuth.hasAdminAuth(appleInfo)) || CommonAuth.hasAuth(loginInfo,sysID,item[i])){
			    				isAuth = true;
			    	    	}
			    		}
			    	}
		    	}
		    	
				// 식단 구분 리스트 조회
				commonmap.put("sysId", sysID);
				List<Map<String, Object>> dietTyList = commonService.selectList("sch_di_diet.selectDietTyList", commonmap.getMap());
				
				if ( dietTyList.size() > 0) {
					 for ( int i = 0; i < dietTyList.size(); i++) {
						
						// 식단구분 불러올 순서값 설정
						if ( commonmap.get("dietTy") == null) {
							 String dietTy = dietTyList.get(0).get("dietTy").toString();
							 commonmap.put("dietTy", dietTy);
						}
					}
				 commonmap.put("dietTyList", dietTyList);
				}
				
				//월초 설정
				if(commonmap.get("monthFirst") == null && commonmap.get("dietDate") == null){
					model.addAttribute("monthFirst", CommonUtil.getMonthFirst());
				}else if(commonmap.get("dietDate") != null && commonmap.get("monthFirst") == null) {
					String bgnde = (String) commonmap.get("dietDate");
					String [] bgndeSplit = bgnde.split("/");
					String year = bgndeSplit[0];
					String month = bgndeSplit[1];				
					String monthFirst = CommonUtil.getFristDay(Integer.parseInt(year), Integer.parseInt(month));
					model.addAttribute("monthFirst", monthFirst);
				} else {
					model.addAttribute("monthFirst", commonmap.get("monthFirst"));
				}

				// 월말 설정
		    	if(commonmap.get("monthFirst") == null  && commonmap.get("dietDate") == null){//평상시, 메뉴를 통한 접근
		    		model.addAttribute("monthEnmt", CommonUtil.getMonthEnmt());
		    	} else if(commonmap.get("dietDate") != null && commonmap.get("monthFirst") == null) {//정보 입력 했을때
		    		String bgnde = (String) commonmap.get("dietDate");
					String [] bgndeSplit = bgnde.split("/");
					String year = bgndeSplit[0];
					String month = bgndeSplit[1];				
					String monthEnmt = CommonUtil.getLastDay(Integer.parseInt(year), Integer.parseInt(month));
		    		model.addAttribute("monthEnmt", monthEnmt);
		    	} else {//나이스연계
		    		model.addAttribute("monthEnmt", commonmap.get("monthEnmt"));
		    	}
				
				// 월초 설정
//		    	if(commonmap.get("monthFirst") == null) {
//		    		model.addAttribute("monthFirst", CommonUtil.getMonthFirst());	
//		    	} else {
//		    		model.addAttribute("monthFirst", commonmap.get("monthFirst"));
//		    	}
//		    	
//		    	// 월말 설정
//		    	if(commonmap.get("monthFirst") == null) {
//		    		model.addAttribute("monthEnmt", CommonUtil.getMonthEnmt());	
//		    	} else {
//		    		model.addAttribute("monthEnmt", commonmap.get("monthEnmt"));
//		    	}
			}
	    	
	    	model.addAttribute("isAuth",isAuth);
		} catch (IOException e) {
			log.debug(" DvDietViewController[selectDietView] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" DvDietViewController[selectDietView] SQLException : " + e.getMessage());
		}
		
		model.addAttribute("content", "nfu/sch/co/dv/dietCalendarView.jsp");
		model.addAttribute("diMap", commonmap.getMap());
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	public void selectDvList(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonMap) {

		List dietList = new ArrayList();
		
		
		String str = "0,1,2,11,12,13";
    	String item[] = str.split(",");
    	boolean isAuth = false;
    	
    	try {
			// 식단 리스트 호출
			List list = commonService.selectList("sch_di_diet.selectDietList", commonMap.getMap());
			
			if ( list != null ) {
				//식단 체크
				for ( int di = 0 ; di < list.size() ; di++) {
					Map diet = (Map) list.get(di);
					if ( diet.get("dietCn") != null ) {
						String dietCn = WebFilterUtil.getSecReverseTxt(diet.get("dietCn").toString());
						dietCn = dietCn.replaceAll("<br />", "\n");
						diet.put("dietCn",dietCn);
						
					}
					dietList.add(diet);
				}	
			}
					
			// 공휴일 리스트 호출
			Map addMap = new HashMap();
			List holiList = CommonHoliday.isLegalHoliday();
			for (int hi = 0; hi < holiList.size(); hi++) {
				 addMap = (HashMap) holiList.get(hi);
				 addMap.put("dietSeq", "holiday");
				 addMap.put("dietDate", addMap.get("bgnde"));
				 addMap.put("dietCn", addMap.get("schdulTitle"));
				 addMap.put("color", "#F78181");
				 dietList.add(hi, addMap);
				 addMap = new HashMap();
			}

			// 대체휴일 리스트 호출
			List alterList = CommonHoliday.isAlternative();
			for (int al = 0; al < alterList.size(); al++) {
				 addMap = (HashMap) alterList.get(al);
				 addMap.put("dietSeq", "holiday");
				 addMap.put("dietDate", addMap.get("bgnde"));
				 addMap.put("dietCn", addMap.get("schdulTitle"));
				 addMap.put("color", "#F78181");
				 dietList.add(al, addMap);
				 addMap = new HashMap();
			}

			// 추가 대체 휴일 리스트 호출
			List addHldyList = commonService.selectList("sch_sc_schdul.selectAddHldyist", commonMap.getMap());
			if ( addHldyList != null) {

				 for (int hl = 0; hl < addHldyList.size(); hl++) {
					  addMap = (Map) addHldyList.get(hl);
					  addMap.put("dietSeq", "holiday");
					  addMap.put("dietCn", addMap.get("hldyTitle"));
					  addMap.put("dietDate", addMap.get("hldyDate"));
					  addMap.put("color", "#F78181");
					  dietList.add(hl, addMap);
					  addMap = new HashMap();
				}
			}
    		// 사용자 정보 호출
			Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			Map resultAt = new HashMap();
	    	if(SSuserInfo !=null){
	    		// 메뉴 접근권한 체크
	        	if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, accessMenuTy)) {
	        		// ajax 결과값 설정
	        		resultAt.put("resultAt", "N");
	    		} else {
	    	    	//사용가능한 권한 체크
	    		    	if(item.length > 0){
	    		    		for(int i=0; i<item.length; i++){
	    		    			if(CommonAuth.hasAuth(SSuserInfo,sysID,item[i])){
	    		    				isAuth = true;
	    		    	    	}
	    		    		}
	    		    		if(isAuth){
	    		    			resultAt.put("resultAt", "Y");
	    		    		}
	    		    	}
	    		}
	    	}else{
	    		resultAt.put("resultAt", "N");
	    	}
	    	dietList.add(0,resultAt);
			
		} catch (IOException e) {
			log.debug(" DvDietViewController[selectDietList] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" DvDietViewController[selectDietList] SQLException : " + e.getMessage());
		}
		Gson gson = new Gson();
		String json = gson.toJson(dietList);
		PrintWriter out = null;
		
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			log.debug("DvDietViewController[selectDvList] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	}
	
	public String selectDietDetailView(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonmap, ModelMap model) {
		
		String str = "0,1,2,11,12,13";
    	String item[] = str.split(",");
    	boolean isAuth = false;
		
    	// 메뉴 접근권한 체크
    	if (!commonMenuAccess.menuAccessCheck(request, commonmap, sysID, accessMenuTy)) {
			return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");
			
		} else {
			try {
				Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
				/*사용가능한 권한 체크*/
		    	if (SSuserInfo != null) {
			    	if(item.length > 0){
			    		for(int i=0; i<item.length; i++){
			    			if(CommonAuth.hasAuth(SSuserInfo,sysID,item[i])){
			    				isAuth = true;
			    	    	}
			    		}
			    	}
		    	}
		    	model.addAttribute("isAuth", isAuth);
				//시스템 아이디 설정
				commonmap.put("sysId", sysID);
				//식단 상세  조회
				String dietDate = AddonUtil.nvlEmpty(""+commonmap.get("dietDate"));
				Map dietInfo = commonService.selectMap("sch_di_diet.selectDietInfo", commonmap.getMap());
				if(dietDate == null|| dietDate.equals("")){
					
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
				}else{
					List dietList = commonService.selectList("sch_di_diet.selectDetailList", commonmap.getMap());
					if(dietList != null){
						for(int i=0; i<dietList.size(); i++){
							Map Listinfo = (Map) dietList.get(i);
							String fileGrpKey = AddonUtil.nvlEmpty(""+Listinfo.get("imageId"));
							if(!fileGrpKey.equals("")){
								commonmap.put("fileGrpKey", fileGrpKey);
								List<Map<String, Object>> fileList = commonService.selectList("sch_cmm_file.fileList", commonmap.getMap());
								for ( int j = 0; j < fileList.size(); j++) {
									  String filePath = fileList.get(j).get("filePath").toString();
									  //경로 필터링
									  filePath = WebFilterUtil.getFilePathFilter(filePath);
									  
									  Listinfo.put("filePath", filePath);
									  dietList.set(i, Listinfo);
								}
							}
						}
					}
					model.addAttribute("dietList", dietList);
				}
				model.addAttribute("dietInfo", dietInfo);
				model.addAttribute("mi", request.getAttribute("currMenuId"));
	
			

				
			} catch (IOException e) {
				log.debug(" DvDietViewController[selectDietDetailView] IOException : " + e.getMessage());
			} catch (SQLException e) {
				log.debug(" DvDietViewController[selectDietDetailView] SQLException : " + e.getMessage());
			}
			model.addAttribute("content", "nfu/sch/co/dv/dietDetailView.jsp");
			model.addAttribute("diMap", commonmap.getMap());
		}
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
	
	public String dietInsertPage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		
		try {	
		String str = "0,1,2,11,12,13";
    	String item[] = str.split(",");
    	boolean isAuth = false;
		
    	// 사용자 정보 호출
		Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    	
		// 오늘날짜 가져오기
		String today = CommonUtil.getDate();
		commonMap.put("beginDt", today);
		
		// 메뉴 접근권한 체크
    	if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, accessMenuTy)) {
    		// ajax 결과값 설정
			return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");
		} else {
	    	/*사용가능한 권한 체크*/
	    	if (SSuserInfo != null) {
		    	if(item.length > 0){
		    		for(int i=0; i<item.length; i++){
		    			if(CommonAuth.hasAuth(SSuserInfo,sysID,item[i])){
		    				isAuth = true;
		    	    	}
		    		}
		    		if(isAuth){
		    			// 식단 구분 리스트 조회
		    			List<Map<String, Object>> dietTyList = commonService.selectList("sch_di_diet.selectDietTyList",commonMap.getMap());
		    			
		    			if (dietTyList.size() > 0) {
		    				for (int i = 0; i < dietTyList.size(); i++) {
		    					// 식단구분 불러올 순서값 설정
		    					if (commonMap.get("dietTy") == "") {
		    						String dietTy = dietTyList.get(0).get("dietTy").toString();
		    						commonMap.put("dietTy", dietTy);
		    					}
		    				}
		    				commonMap.put("dietTyList", dietTyList);
		    			}
		    		}else{
		    			return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");
		    		}
		    	}
	    	}
		}
		} catch (IOException e) {
			log.debug(" DvDietViewController[selectDietManage] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" DvDietViewController[selectDietManage] SQLException : " + e.getMessage());
		}

		model.addAttribute("content", "nfu/sch/co/dv/dietInsert.jsp");
		model.addAttribute("diMap", commonMap.getMap());
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	public void insertDietInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		try {
			
			// 시스템 아이디 설정
			String sysId = "";
			if (commonMap.get("sysId") != null) {
					sysId = (String) commonMap.get("sysId");
			} else {
				commonMap.put("resultAt", "N");
			}
			
			String str = "0,1,2,11,12,13";
	    	String item[] = str.split(",");
	    	boolean isAuth = false;
	    	
			// 사용자 정보 호출
			Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			// 메뉴 접근권한 체크
	    	if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, accessMenuTy)) {
	    		// ajax 결과값 설정
				commonMap.put("resultAt", "N");
				
			} else {
		    	/*사용가능한 권한 체크*/
		    	if (SSuserInfo != null) {
			    	if(item.length > 0){
			    		for(int i=0; i<item.length; i++){
			    			if(CommonAuth.hasAuth(SSuserInfo,sysID,item[i])){
			    				isAuth = true;
			    	    	}
			    		}
			    		if(isAuth){
			    			commonMap.put("monthFirst", commonMap.get("dietDate"));
			    			commonMap.put("monthEnmt", commonMap.get("dietDate"));
			    			//식단 상세  조회
							List dietList = commonService.selectList("sch_di_diet.selectDietList", commonMap.getMap());
			    			if(dietList.size() > 0 && dietList != null){
			    				commonMap.put("resultAt", "DPLCT");
			    			}else{
			    				MultipartRequest multipartReq = (MultipartRequest) request;
			    				List<Map<String, Object>> fileList = null;
			    				
			    				// 파일 확장 폴더
			    				String fileExtFolder = "di";
			    				commonMap.put("fileExtFolder", fileExtFolder);
			    				
			    				// 파일업로드
			    				fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commonMap.getMap());
			    				
			    				// 파일 정보 DB 입력
			    				if (fileList.size() > 0) {
			    					for (int i = 0; i < fileList.size(); i++) {
			    						commonMap.putAll((Map<? extends String, ? extends Object>) fileList.get(i));
			    						
			    						// 파일 PATH 세팅
			    						String fileStreCours = fileList.get(i).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
			    						commonMap.put("fileStreCours", fileStreCours); 
			    						
			    						//파일 아이디 조회
			    						String newFileId = (String) commonService.selectObject("sch_cmm_file.selectfileId", commonMap.getMap());
			    						
			    						//파일 아이디 설정
			    						commonMap.put("fileId",newFileId);
			    						commonMap.put("fileGrpKey",newFileId);
			    						
			    						//파일 그룹 정보 입력
			    						commonService.insertQuery("sch_cmm_file.fileMasterInsert", commonMap.getMap());
			    						
			    						//파일 세부 정보 입력
			    						commonService.insertQuery("sch_cmm_file.fileDetailInsert", commonMap.getMap());
			    					}
			    				}

			    				// 식단 구분 입력 ( 초기 상태 )
			    				if (commonMap.get("dietAddTy").toString().equals("N") && commonMap.get("dietTySeq").toString().equals("N")) {
			    					commonService.insertQuery("sch_di_diet.insertDietTyInfo", commonMap.getMap());
			    					Map<String, Objects> tySeqInfo = commonService.selectMap("sch_di_diet.selectSeqDietTy", commonMap.getMap());
			    					commonMap.put("dietTySeq", tySeqInfo.get("currval"));
			    				}

			    				// 식단 구분 새로 추가 할 경우
			    				if (!commonMap.get("dietAddTy").toString().equals("N")) {
			    					commonService.insertQuery("sch_di_diet.insertDietTyInfo", commonMap.getMap());
			    					Map<String, Objects> tySeqInfo = commonService.selectMap("sch_di_diet.selectSeqDietTy", commonMap.getMap());
			    					commonMap.put("dietTySeq", tySeqInfo.get("currval"));
			    				}
			    				
			    				// 식단정보입력
			    				commonService.insertQuery("sch_di_diet.insertDietInfo", commonMap.getMap());
			    				
			    				// ajax 결과값 설정
			    				commonMap.put("resultAt", "Y");
			    			}
			    			
			    		}
			    	}
		    	}
			}
		} catch (IOException e) {
			log.debug(" DvDietViewController[insertDietInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" DvDietViewController[insertDietInfo] SQLException : " + e.getMessage());
		}

		PrintWriter out = null;
		response.setCharacterEncoding("utf-8");
		Gson gson = new Gson();
		String json = gson.toJson(commonMap.getMap());
		
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			log.debug(" DvDietViewController[insertDietInfo - out.print(json)] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	}
	
	public String dietUpdatePage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		
		try {	
		String str = "0,1,2,11,12,13";
    	String item[] = str.split(",");
    	boolean isAuth = false;
		
    	// 사용자 정보 호출
		Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    	
		// 오늘날짜 가져오기
		String today = CommonUtil.getDate();
		commonMap.put("beginDt", today);
		
		// 메뉴 접근권한 체크
    	if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, accessMenuTy)) {
    		// ajax 결과값 설정
			return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");
		} else {
	    	/*사용가능한 권한 체크*/
	    	if (SSuserInfo != null) {
		    	if(item.length > 0){
		    		for(int i=0; i<item.length; i++){
		    			if(CommonAuth.hasAuth(SSuserInfo,sysID,item[i])){
		    				isAuth = true;
		    	    	}
		    		}
		    		if(isAuth){
		    			// 식단 구분 리스트 조회
		    			List<Map<String, Object>> dietTyList = commonService.selectList("sch_di_diet.selectDietTyList",commonMap.getMap());
		    			
		    			if (dietTyList.size() > 0) {
		    				for (int i = 0; i < dietTyList.size(); i++) {
		    					// 식단구분 불러올 순서값 설정
		    					if (commonMap.get("dietTy") == "") {
		    						String dietTy = dietTyList.get(0).get("dietTy").toString();
		    						commonMap.put("dietTy", dietTy);
		    					}
		    				}
		    				commonMap.put("dietTyList", dietTyList);
		    			}
		    			
		    			
						//식단 상세  조회
						Map dietInfo = commonService.selectMap("sch_di_diet.selectDietInfo", commonMap.getMap());
						model.addAttribute("mi", request.getAttribute("currMenuId"));
			
						// fileId(fileGrpKey) NULL 값 처리
						if ( dietInfo == null) {
							 model.addAttribute("fileGrpKey", null);
							 model.addAttribute("dietInfo", dietInfo);
							 
						} else {
							
							//파일 그룹키 설정
							model.addAttribute("fileGrpKey", dietInfo.get("imageId"));
							commonMap.put("fileGrpKey", dietInfo.get("imageId"));
							
							// 파일 이름 확보를 위한 파일 정보 조회
							List<Map<String, Object>> fileList = commonService.selectList("sch_cmm_file.fileList", commonMap.getMap());
							for ( int i = 0; i < fileList.size(); i++) {
								  String streFileNm = fileList.get(i).get("streFileNm").toString();
								  dietInfo.put("streFileNm", streFileNm);
							}
							
							//식단내용 체크
//							if( dietInfo.get("dietCn") != null ){
//								dietInfo.put("dietCn", CommonUtil.getTextareaPrint(dietInfo.get("dietCn").toString()) );
//							}
//							//원산지 체크	
//							if( dietInfo.get("orgplce") != null ){
//								dietInfo.put("orgplce", CommonUtil.getTextareaPrint(dietInfo.get("orgplce").toString()) );
//							}
							
							model.addAttribute("dietInfo", dietInfo);
					    }
		    			
		    			
		    			
		    		}else{
		    			return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");
		    		}
		    	}
	    	}
		}
		} catch (IOException e) {
			log.debug(" DvDietViewController[selectDietManage] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" DvDietViewController[selectDietManage] SQLException : " + e.getMessage());
		}

		model.addAttribute("content", "nfu/sch/co/dv/dietModifyView.jsp");
		model.addAttribute("diMap", commonMap.getMap());
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	public void updateDietInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {

		try {
			// 시스템 아이디 설정
			String sysId = "";
			if (commonMap.get("sysId") != null) {
				sysId = (String) commonMap.get("sysId");
			} else {
				commonMap.put("resultAt", "N");
			}
			
			String str = "0,1,2,11,12,13";
	    	String item[] = str.split(",");
	    	boolean isAuth = false;
			
			// 사용자 정보 호출
			Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			
			// 메뉴 접근권한 체크
	    	if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, accessMenuTy)) {
	    		// ajax 결과값 설정
				commonMap.put("resultAt", "N");
				
			} else {
				/*사용가능한 권한 체크*/
		    	if (SSuserInfo != null) {
			    	if(item.length > 0){
			    		for(int i=0; i<item.length; i++){
			    			if(CommonAuth.hasAuth(SSuserInfo,sysID,item[i])){
			    				isAuth = true;
			    	    	}
			    		}
			    		if(isAuth){
			    			String dietTyCk = AddonUtil.nvlEmpty(""+commonMap.get("dietTyCk"));
			    			commonMap.put("monthFirst", commonMap.get("dietDate"));
			    			commonMap.put("monthEnmt", commonMap.get("dietDate"));
			    			List dietList = new ArrayList<>();
			    			if(dietTyCk.equals("Y")){
			    				dietList = commonService.selectList("sch_di_diet.selectDietList", commonMap.getMap());
			    			}
			    			if(dietList.size() > 0 && dietList != null ){
			    				commonMap.put("resultAt", "DPLCT");
			    			}else{
							MultipartRequest multipartReq = (MultipartRequest) request;
							List<Map<String, Object>> fileList = null;
							
							// 파일 확장 폴더
							String fileExtFolder = "di";
							commonMap.put("fileExtFolder", fileExtFolder);
							
							// 파일업로드
							fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commonMap.getMap());
							
							// 새로운 파일을 첨부를 하지 않았을 경우
							if (fileList.size() > 0) {
								// 파일 정보 DB 입력
								for (int i = 0; i < fileList.size(); i++) {
									commonMap.putAll((Map<? extends String, ? extends Object>) fileList.get(i));
									
									// 파일 PATH 세팅
									String fileStreCours = fileList.get(i).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
									commonMap.put("fileStreCours", fileStreCours);
									
									//파일 아이디 조회
									String newFileId = (String) commonService.selectObject("sch_cmm_file.selectfileId", commonMap.getMap());
									
									//파일 아이디 설정
									commonMap.put("fileId",newFileId);
									commonMap.put("fileGrpKey",newFileId);
									
									//파일 그룹 정보 입력
									commonService.insertQuery("sch_cmm_file.fileMasterInsert", commonMap.getMap());
									
									//파일 세부 정보 입력
									commonService.insertQuery("sch_cmm_file.fileDetailInsert", commonMap.getMap());
								}
								
							}
							// 식단 구분 새로 추가 할 경우
							if (!commonMap.get("dietAddTy").toString().equals("N")) {
								commonService.insertQuery("sch_di_diet.insertDietTyInfo", commonMap.getMap());
								Map<String, Objects> tySeqInfo = commonService.selectMap("sch_di_diet.selectSeqDietTy", commonMap.getMap());
								commonMap.put("dietTySeq", tySeqInfo.get("currval"));
							}

							// 식단관리 수정
							commonService.updateQuery("sch_di_diet.updateDietInfo", commonMap.getMap());
							
							// ajax 결과값 설정
							commonMap.put("resultAt", "Y");
			    			}
						}
		    		}
		    	}
			}
			
		} catch (IOException e) {
			log.debug(" DvDietViewController[updateDietInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" DvDietViewController[updateDietInfo] SQLException : " + e.getMessage());
		}

		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(commonMap.getMap());
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(" DvDietViewController[updateDietInfo] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	}
	
	public void deleteDietInfo(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		
		try {
			
			// 시스템 아이디 설정
			String sysId = "";
			if (commonMap.get("sysId") != null) {
				sysId = (String) commonMap.get("sysId");
			} else {
				commonMap.put("resultAt", "N");
			}
			
			String str = "0,1,2,11,12,13";
	    	String item[] = str.split(",");
	    	boolean isAuth = false;

			
			// 사용자 정보 호출
			Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			// 메뉴 접근권한 체크
	    	if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, accessMenuTy)) {
	    		// ajax 결과값 설정
				commonMap.put("resultAt", "N");
				
			} else {
		    	/*사용가능한 권한 체크*/
		    	if (SSuserInfo != null) {
			    	if(item.length > 0){
			    		for(int i=0; i<item.length; i++){
			    			if(CommonAuth.hasAuth(SSuserInfo,sysID,item[i])){
			    				isAuth = true;
			    	    	}
			    		}
			    		if(isAuth){
							// 이미지 파일 삭제
				 			 if (commonMap.get("imageId") != null ) {
				 						
				 				 String imageId = commonMap.get("imageId").toString();
				 				 CommonMap secondMap = new CommonMap();
				 				 secondMap.put("fileGrpKey", imageId);
				 				 
				 				 //파일정보 조회
				 				 List<Map<String, Object>> fileList = commonService.selectList("sch_cmm_file.fileList", secondMap.getMap());
				 						
				 				 if ( fileList != null ) {
				 					 
				 					 for ( int i = 0; i < fileList.size(); i++ ) {
				 						   String filePath = fileList.get(i).get("filePath").toString();
				 						   String fileKey = fileList.get(i).get("fileKey").toString();
				 						   secondMap.put("fileKey", fileKey);
				 						   
				 						   //경로 필터링
				 							filePath = WebFilterUtil.getFilePathFilter(filePath);
				 								  
				 						   //파일삭제
				 						   commonFileService.fileDelete(filePath);
				 								  
				 						   //파일 디테일 관리 사용여부 N
				 						   commonService.updateQuery("sch_cmm_file.fileDelete", secondMap.getMap());
				 				     }
				 							
				 				   //파일 관리 테이블 사용여부 N
				 				   commonService.updateQuery("sch_cmm_file.fileDeleteAll", secondMap.getMap());
				 				 }
				 			  }
							
							// 식단 삭제
							commonService.deleteQuery("sch_di_diet.deleteDietInfo", commonMap.getMap());
							commonMap.put("resultAt", "Y");
			    		}
			    	}
		    	}
			}
		} catch (IOException e) {
			log.debug(" DvDietViewController[deleteDietInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" DvDietViewController[deleteDietInfo] SQLException : " + e.getMessage());
		}
		
		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(commonMap.getMap());
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(" DvDietViewController[deleteDietInfo] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	}
	
	public void dietCrawling(@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonmap, ModelMap model) throws Exception {
		Map<String, Object> resultMap = new HashMap<String, Object>();
		//BufferedReader br = null;
		//InputStreamReader isr = null;
		int count = 0;
		
		try {
			// 사용가능한 권한 체크
			Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			Map<String, Object> appleInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			boolean isAuth = false;
			
			// 크롤링 기능 사용권한 배열을 활용하여 사용여부를 체크한다.
			if (loginInfo != null) {
				for(int idx = 0; idx < useCrawAuthor.length; idx++) {
					isAuth |= CommonAuth.hasAuth(loginInfo, sysID, useCrawAuthor[idx]);
				}
			}
			
			// 사용불가인 경우, 예외처리를 발생 시켜 오류로 만든다.
			if (appleInfo == null && !CommonAuth.hasMasterAuth(appleInfo) && !isAuth) {
				count = -1;
				throw new Exception("접근 불가능한 권한입니다.");
			}
			
			String year = (String) commonmap.get("year");
			String month = (String) commonmap.get("month");
			{
				month = month.length() == 1 ? "0" + month : month;
				commonmap.put("month", month);
			}
			
			// 해당 월 삭제
			String strYear = year + "/" + month;
			count = commonService.deleteQuery("sch_di_diet.deleteDietCrawling", commonmap.getMap());
			
			// 매주 토요일 및 마지막날 구하기
			String selday[] = new String[10]; // 토요일 날짜를 저장한다.
			int ee= 0 ;
			Calendar cal = Calendar.getInstance();
			cal.set(Integer.parseInt(year), Integer.parseInt(month)-1, 1);
			int maxDate = cal.getActualMaximum(Calendar.DAY_OF_MONTH); // 월의 마지막날
			
			for(int i=1; i<maxDate+1; i++){
				cal.clear();
				cal.set(Integer.parseInt(year), Integer.parseInt(month)-1, i);
				if(cal.get(cal.DAY_OF_WEEK)==7){
					if(i>9){
						selday[ee]=Integer.toString(i);
						ee++;
					}else{
						selday[ee]="0"+Integer.toString(i);
						ee++;
					}
				}
				cal.clear();
			}
			
			for(int t=0; t<10; t++){
				if(selday[t]==null){
					if(!selday[t-1].equals(Integer.toString(maxDate))){
						selday[t]=Integer.toString(maxDate);
						break;
					}else{
						// 마지막주 토욜일의 날짜와, 달의 마지막 날짜가 같을경우
						break;
					}
				}
			}
			
			// 대상 학교정보 조회
			Map<String, Object> sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", commonmap.getMap());
			
			// 조식, 중식, 석식 세 번 해야한다.
			for(int foodck=1; foodck<4; foodck++){
				
				// 1주단위로 
				for(int p=0; p<7; p++){
					String day[] = new String [7];	//날짜
					String descs[] =  new String [7];	//식단
					String made[] = new String [7];	//원산지
					String nutrient[] = new String [7];	//영양성분
					String Kcal[] = new String [7]; // 칼로리
					int cheker_day = 0;	//요일별 체크
					String made1 = ""; //식재료
					String nutrient1 = ""; //영양성분  
					String getUrl = "";
					
					// 달의 주의 개수만큼
					if(selday[p] != null){
						getUrl = "https://par.cne.go.kr/spr_sci_md01_001.do?schYmd="+year+month+selday[p]+"&schMmealScCode="+foodck+"&schulCode="+sysInfo.get("dietInsttCode")+"&schulKndScCode=0"+sysInfo.get("dietInsttSeCode")+"&schulCrseScCode="+sysInfo.get("dietInsttSeCode");
						URL       		url   	= new URL(getUrl);
						HttpURLConnection uCon = (HttpURLConnection) url.openConnection();
						
						InputStream is = null;
						try {
						    is = uCon.getInputStream(); // InputStream 얻기
						
							try (InputStreamReader isr = new InputStreamReader(uCon.getInputStream(), "UTF-8");
								     BufferedReader br = new BufferedReader(isr)) {
								String     	line	= null;
								boolean 	start = false;
								int iBegin = 0;
								int iEnd = 0;
								String cheker = null;	// 체크(식단목록/원산지/식재료/영양성분 구분)
								boolean cheker_sun = false; // 일요일인지 체크
							
								while((line=br.readLine()) != null) {
									if(line.indexOf("<!-- 주간식단표 -->") > -1) {
										start = true;
									}
									
									if(line.indexOf("<!-- //sub content -->") > -1) break;
									
									// 식단 가져오기
									if(start){
										// 1. 날짜 가져오기
										if(start&&line.indexOf("<th scope=\"col\" class=\"point2\">")>-1&&line.indexOf("(일)")>-1){
											iBegin = line.indexOf("<th scope=\"col\" class=\"point2\">")+31;
											iEnd = line.indexOf("(");
											day[0] = line.substring(iBegin, iEnd).replaceAll("\\.", "/");
										}else if(start&&line.indexOf("<th scope=\"col\">")>-1&&line.indexOf("(월)")>-1){
											iBegin = line.indexOf("<th scope=\"col\">")+16;
											iEnd = line.indexOf("(");
											day[1] = line.substring(iBegin, iEnd).replaceAll("\\.", "/");
										}else if(start&&line.indexOf("<th scope=\"col\">")>-1&&line.indexOf("(화)")>-1){
											iBegin = line.indexOf("<th scope=\"col\">")+16;
											iEnd = line.indexOf("(");
											day[2] = line.substring(iBegin, iEnd).replaceAll("\\.", "/");
										}else if(start&&line.indexOf("<th scope=\"col\">")>-1&&line.indexOf("(수)")>-1){
											iBegin = line.indexOf("<th scope=\"col\">")+16;
											iEnd = line.indexOf("(");
											day[3] = line.substring(iBegin, iEnd).replaceAll("\\.", "/");
										}else if(start&&line.indexOf("<th scope=\"col\">")>-1&&line.indexOf("(목)")>-1){
											iBegin = line.indexOf("<th scope=\"col\">")+16;
											iEnd = line.indexOf("(");
											day[4] = line.substring(iBegin, iEnd).replaceAll("\\.", "/");
										}else if(start&&line.indexOf("<th scope=\"col\">")>-1&&line.indexOf("(금)")>-1){
											iBegin = line.indexOf("<th scope=\"col\">")+16;
											iEnd = line.indexOf("(");
											day[5] = line.substring(iBegin, iEnd).replaceAll("\\.", "/");
										}else if(start&&line.indexOf("<th scope=\"col\" class=\"last point1\">")>-1&&line.indexOf("(토)")>-1){
											iBegin = line.indexOf("<th scope=\"col\" class=\"last point1\">")+36;
											iEnd = line.indexOf("(");
											day[6] = line.substring(iBegin, iEnd).replaceAll("\\.", "/");
										}
										
										// 2. 식단가져오기
										// 2-1 식단목록으로 들어왔는지 체크
										if(start && line.indexOf("<!--  식단목록 -->")>-1){
											cheker = "descs";
											continue;
										}else if(start && cheker==null){
											continue;
										}
										
										// 2-2 일요일 생략
										/*if(start && cheker.equals("descs") && line.indexOf("<td class=\"textC\"> </td>")>-1 && !cheker_sun){
											cheker_sun = true;
											continue;
										}*/
										
										// 2-3 각 요일별 식단을 넣는다.
										//if(start && cheker.equals("descs") && cheker_sun){
										if(start && cheker.equals("descs")){
											if(start && (line.indexOf("<td class=\"textC\">")>-1 || line.indexOf("<td class=\"textC last\">")>1)){
												if(line.indexOf("<td class=\"textC\">")>-1){
													iBegin = line.indexOf("<td class=\"textC\">")+18;
												}else if(line.indexOf("<td class=\"textC last\">")>1){
													iBegin = line.indexOf("<td class=\"textC last\">")+23;
												}
												iEnd = line.indexOf("</td>");
												descs[cheker_day] =  line.substring(iBegin, iEnd);
												if(cheker_day<6){
													cheker_day++;	//월~금일 경우 다음 요일로 넘어갈 수 있게 함
												}else{
													cheker_day = 0;
													cheker_sun = false;		//토요일일 경우 모든 체커를 중지 시킴
												}
											}
										}
										
										// 3. 원산지 가져오기
										// 3-1 원산지로 들어왔는지 체크
										if(start && line.indexOf("<!--  원산지목록 -->")>-1){
											cheker = "made";
											continue;
										}
										
										// 3-2 식재료를 넣는다.
										if(start && line.indexOf("<th scope=\"row\">")>-1 && cheker.equals("made")){
											iBegin = line.indexOf("<th scope=\"row\">") + 16;
											iEnd = line.indexOf("</th>");
											made1 = line.substring(iBegin, iEnd);
										}
										
										// 3-3 일요일 생략
										/*if(start && cheker.equals("made") && line.indexOf("<td class=\"textC\"></td>")>-1 && !cheker_sun){
										cheker_sun = true;
										continue;
										}*/
										
										// 3-4 각 요일별 식재료를 넣는다.
										//if(start && cheker.equals("made") && cheker_sun){
										if(start && cheker.equals("made")){
											if(start && (line.indexOf("<td class=\"textC\">")>-1 || line.indexOf("<td class=\"textC last\">")>1)){
												if(line.indexOf("<td class=\"textC\">")>-1){
													iBegin = line.indexOf("<td class=\"textC\">")+18;
												}else if(line.indexOf("<td class=\"textC last\">")>1){
													iBegin = line.indexOf("<td class=\"textC last\">")+23;
												}
												iEnd = line.indexOf("</td>");
												if(!line.substring(iBegin, iEnd).equals("")){
													made[cheker_day] =  made[cheker_day] + made1 +" : "+line.substring(iBegin, iEnd)+"<br />";
												}
												if(cheker_day<6){
													cheker_day++;	//월~금일 경우 다음 요일로 넘어갈 수 있게 함
												}else{
													cheker_day = 0;
													cheker_sun = false;		//토요일일 경우 모든 체커를 중지 시킴
												}
											}
										}
										
										// (경북 DB에는 영양성분을 지정한 컬럼이 존재하지 않아 주석처리한다...칼로리때문에 추석 해제)
										// 4. 영양성분 가져오기
										// 4-1 영양소 부분으로 들어왔는지 체크한다.
										if(start && line.indexOf("<th scope=\"col\">영양소</th>")>-1){
											cheker = "nutrient";
											continue;
										}
										
										// 4-2 첫줄은 넘어간다.
										if(start && (line.indexOf("<th scope=\"row\">영양량</th>")>-1 || line.indexOf("<th scope=\"row\" class=\"last\">영양량</th>")>-1) && cheker.equals("nutrient")){
											continue;
										}
										
										// 4-3 영양성분를 넣는다
										if(start && line.indexOf("<th scope=\"row\">")>-1 && cheker.equals("nutrient")){
											iBegin = line.indexOf("<th scope=\"row\">") + 16;
											iEnd = line.indexOf("</th>");
											nutrient1 = line.substring(iBegin, iEnd);
										}
										
										// 4-4 일요일 생략
										//if(start && cheker.equals("nutrient") && line.indexOf("<td class=\"textC\">0</td>")>-1 && !cheker_sun){
										//	cheker_sun = true;
										//	continue;
										//}
										
										// 4-5 각 요일별 영양성분을 넣는다.
										//if(start && cheker.equals("nutrient") && cheker_sun){
										if(start && cheker.equals("nutrient")){
											if(start && (line.indexOf("<td class=\"textC\">")>-1 || line.indexOf("<td class=\"textC last\">")>1)){
												if(line.indexOf("<td class=\"textC\">")>-1){
													iBegin = line.indexOf("<td class=\"textC\">")+18;
												}else if(line.indexOf("<td class=\"textC last\">")>1){
													iBegin = line.indexOf("<td class=\"textC last\">")+23;
												}
												iEnd = line.indexOf("</td>");
												if(!line.substring(iBegin, iEnd).equals("0")){
													nutrient[cheker_day] =  nutrient[cheker_day] + nutrient1 +" : "+line.substring(iBegin, iEnd)+"<br />";
													if(nutrient1.equals("에너지(kcal)")){
														Kcal[cheker_day] = line.substring(iBegin, iEnd);
													}
												}
												if(cheker_day<6){
													cheker_day++;	//월~금일 경우 다음 요일로 넘어갈 수 있게 함
												}else{
													cheker_day = 0;
													cheker_sun = false;		//토요일일 경우 모든 체커를 중지 시킴
												}
											}
										}
									}
								}
							}
						} catch (IOException e) {
							log.error("식단일정 크롤링에 실패하였습니다.", e.getCause());
							resultMap.put("result", "fail");
							count = -1;
						} finally {
						    if (is != null) {
						        try {
						            is.close(); // InputStream 안전하게 닫기
						        } catch (IOException e) {
						        	log.error("식단일정 크롤링에 실패하였습니다.", e.getCause());
									resultMap.put("result", "fail");
									count = -1;
						        }
						    }
						    if (uCon instanceof HttpURLConnection) {
						        ((HttpURLConnection) uCon).disconnect(); // HTTP 연결 종료
						    }
						}
						
						
						// 2018.03.02 수정 ::: r<6 --> r<7 토요일의 식단도 받아오도록 수정
						for( int r=0; r<7; r++ ){
							if(day[r] != null && day[r].substring(5, 7).equals(month) && descs[r]!=null){	//선택한 달과 일치하는 데이터인지 체크
								if(descs[r].trim()!=null && !descs[r].trim().equals("")){		//급식이 입력된 달인지, 메뉴로 체크
									Map<String, Object> insertMap = new HashMap<String, Object>();
									if (foodck == 1) {
										insertMap.put("dietTypeNm", "조식");
									} else if (foodck == 2) {
										insertMap.put("dietTypeNm", "중식");
									} else if (foodck == 3) {
										insertMap.put("dietTypeNm", "석식");
									}
									insertMap.put("sysId", sysID);
									insertMap.put("dietDate", day[r]);
									insertMap.put("dietCn", descs[r].replaceAll("null", ""));
									insertMap.put("dietCal", Kcal[r]);
									insertMap.put("orgplce", made[r].replaceAll("null", ""));
									insertMap.put("imageId", "");
									
									commonService.insertQuery("sch_di_diet.insertDietCrawling", insertMap);
									
									count++;
								}
							}
						}
					}else{
						break;
					}
				}
			}
		} catch(IOException e) {
			log.error("식단일정 크롤링에 실패하였습니다.", e.getCause());
			resultMap.put("result", "fail");
			count = -1;
		} catch(Exception e) {
			log.error("식단일정 크롤링에 실패하였습니다.", e.getCause());
			resultMap.put("result", "fail");
			count = -1;
		} finally {
			//if(isr!=null){ try{ isr.close(); }catch(IOException e){}catch(Exception e){}finally{ isr=null; } }
			//if(br!=null){ try{ br.close(); }catch(IOException e){}catch(Exception e){}finally{ br=null; } }
			
			PrintWriter out = null;
			out = response.getWriter();
			response.setCharacterEncoding("utf-8");

			if(count > 0) {
				resultMap.put("result", "succ");
				System.out.println("식단일정 크롤링에 성공하였습니다.");
			} else if(count == 0) {
				resultMap.put("result", "noData");
				System.out.println("데이터가 없습니다.");
			}

			Gson json = new Gson();
			out.print(json.toJson(resultMap));
			
			out.flush();
			out.close();
		}
	}
	
	public void newdietCrawling(@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonmap, ModelMap model) throws Exception {
		Map<String, Object> resultMap = new HashMap<String, Object>();
		//BufferedReader br = null;
		//InputStreamReader isr = null;
		int count = 0;
		
		try {
			// 사용가능한 권한 체크
			Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			Map<String, Object> appleInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			boolean isAuth = false;
			
			// 크롤링 기능 사용권한 배열을 활용하여 사용여부를 체크한다.
			if (loginInfo != null) {
				for(int idx = 0; idx < useCrawAuthor.length; idx++) {
					isAuth |= CommonAuth.hasAuth(loginInfo, sysID, useCrawAuthor[idx]);
				}
			}
			
			// 사용불가인 경우, 예외처리를 발생 시켜 오류로 만든다.
			if (appleInfo == null && !CommonAuth.hasMasterAuth(appleInfo) && !isAuth) {
				count = -1;
				throw new Exception("접근 불가능한 권한입니다.");
			}
			
			String year = (String) commonmap.get("year");
			String month = (String) commonmap.get("month");
			{
				month = month.length() == 1 ? "0" + month : month;
				commonmap.put("month", month);
			}
			
			// 대상 학교정보 조회
			Map<String, Object> sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", commonmap.getMap());
			String openapiCode = AddonUtil.nvlEmpty(sysInfo.get("openapiCode")+"");
			
			// 해당 월 삭제
			String strYear = year + "/" + month;
			count = commonService.deleteQuery("sch_di_diet.deleteDietCrawling", commonmap.getMap());
			
			// 식단 정보 START
			StringBuilder urlBuilder = new StringBuilder("https://open.neis.go.kr/hub/mealServiceDietInfo"); // url
			
			String Type = "xml";
			String pIndex = "1";
			String pSize = "100";
			
			// 필수 파라메타
	        urlBuilder.append("?"+URLEncoder.encode("Type","UTF-8")+"="+URLEncoder.encode(Type,"UTF-8")); // 호출문서(필수) : json, xml
	        urlBuilder.append("&"+URLEncoder.encode("pIndex","UTF-8")+"="+URLEncoder.encode(pIndex,"UTF-8")); // 페이지위치(필수) : 기본값 1
	        urlBuilder.append("&"+URLEncoder.encode("pSize","UTF-8") + "=" + URLEncoder.encode(pSize,"UTF-8")); // 페이지 당 신청 숫자(필수) : 기본값100
	        urlBuilder.append("&"+URLEncoder.encode("ATPT_OFCDC_SC_CODE","UTF-8")+"="+URLEncoder.encode("S10","UTF-8")); // 시도교육청코드(필수) : 경북 : R10 / 경남 : S10
	        // urlBuilder.append("&"+URLEncoder.encode("SCHUL_CODE","UTF-8")+"="+URLEncoder.encode(sysInfo.getConnNeisCDFood(),"UTF-8")); // 학교코드(필수)
	        urlBuilder.append("&"+URLEncoder.encode("SD_SCHUL_CODE","UTF-8")+"="+URLEncoder.encode(openapiCode,"UTF-8")); // 2018.10.25 변경된 표준학교코드 사용(필수)
//	        urlBuilder.append("&"+URLEncoder.encode("KEY","UTF-8")+"=3fc3f76c787944b293ae9dfb1807d5ea"); // KEY(필수) : 값을 입력하지 않을 경우 default로 테스트 정보만 넘어오게됨(경북)
	        urlBuilder.append("&"+URLEncoder.encode("KEY","UTF-8")+"=b7e98ca8069c4adbaceb7fce20e510d8"); // KEY(필수) : 값을 입력하지 않을 경우 default로 테스트 정보만 넘어오게됨
	       
	        // 추가 파라메타(검색)
	        //urlBuilder.append("&"+URLEncoder.encode("MMEAL_SC_CODE","UTF-8")+"="+URLEncoder.encode(,"UTF-8")); // 급식구분코드(조,중,석) 
	        urlBuilder.append("&"+URLEncoder.encode("MLSV_YMD","UTF-8")+"="+URLEncoder.encode(year+month,"UTF-8")); // 급식일자
	        
			
			// http://open.neis.go.kr/hub/mealServiceDietInfo?Type=xml&pIndex=1&pSize=100&ATPT_OFCDC_SC_CODE=R10&SD_SCHUL_CODE=8761111&MLSV_YMD=201810
			String getUrl = "https://open.neis.go.kr/hub/mealServiceDietInfo?Type="+Type+"&pIndex="+pIndex+"&pSize="+pSize+"&ATPT_OFCDC_SC_CODE=S10&SD_SCHUL_CODE="+openapiCode+"&KEY=b7e98ca8069c4adbaceb7fce20e510d8&MLSV_YMD="+year+month;
			System.out.println("==== Food Data Start ====");
	       /* System.out.println("URL -> " + urlBuilder.toString());*/
//	        System.out.println("URL -> " + getUrl);
	        
//		        URL 			   url = new URL(urlBuilder.toString());
//		        System.out.println("url : " + url);
//		        HttpURLConnection conn = (HttpURLConnection)url.openConnection();
//		        System.out.println("conn : " + conn);
//		        BufferedReader 		br = new BufferedReader(new InputStreamReader(conn.getInputStream()));
//		        System.out.println("br : " + br);
		        
		        
		        URL 			url		= new URL(getUrl);
//		        URLConnection 	conn	= url.openConnection();
			
				// 외부 통신 proxy 사용
				String proxyServer = GlobalsConfigMap.getProxyServer();
				Proxy proxy = new Proxy(Proxy.Type.HTTP , new InetSocketAddress(proxyServer, 3128));
				HttpURLConnection con = null;
				
				try {
					con = (HttpURLConnection) url.openConnection(proxy);
				
					 try (InputStream is = con.getInputStream();
							 InputStreamReader isr = new InputStreamReader(con.getInputStream(), "UTF-8");
						     BufferedReader br = new BufferedReader(isr)) {
			        
				        String line;
				        boolean check = false; // 정상처리여부
				        
				        int iBegin = 0;
				        int iEnd = 0;
				        
				        Map<String, Object> insertMap = new HashMap<String, Object>();
				        // 기본정보 세팅
				        
				        while ((line = br.readLine()) != null) {
		
				        	if(check){
				            	// 데이터 가공 Start
				            	if( line.indexOf("<MMEAL_SC_NM>") > -1 ){ // 조식, 중식, 석식
				            		iBegin = line.indexOf("<MMEAL_SC_NM><![CDATA[")+22;
				            		iEnd = line.indexOf("]]></MMEAL_SC_NM>");
									String foodType = line.substring(iBegin, iEnd);
									if(foodType.equals("조식")) insertMap.put("dietTypeNm", "아침식사");
									else if(foodType.equals("중식")) insertMap.put("dietTypeNm", "점심식사");
									else if(foodType.equals("석식")) insertMap.put("dietTypeNm", "저녁식사");
									
				            	}
				            	else if( line.indexOf("<MLSV_YMD>") > -1 ){ // 날자
				            		iBegin = line.indexOf("<MLSV_YMD><![CDATA[")+19;
				            		iEnd = line.indexOf("]]></MLSV_YMD>");
									String date = line.substring(iBegin, iEnd);
									String foodYear  = date.substring(0, 4);
									String foodMonth = date.substring(4, 6);
									String foodDate  = date.substring(6);
									insertMap.put("dietDate", foodYear+"/"+foodMonth+"/"+foodDate);
				            	}
				            	else if( line.indexOf("<DDISH_NM>") > -1 ){ // 메뉴
				            		iBegin = line.indexOf("<DDISH_NM><![CDATA[")+19;
				            		iEnd = line.indexOf("]]></DDISH_NM>");
				            		String foodMenu = line.substring(iBegin, iEnd);
				            		foodMenu = foodMenu.replaceAll("<br/>", "\n");
				            		insertMap.put("dietCn", foodMenu);
				            	}
				            	else if( line.indexOf("<ORPLC_INFO>") > -1 ){ // 원산지
				            		iBegin = line.indexOf("<ORPLC_INFO><![CDATA[")+21;
				            		iEnd = line.indexOf("]]></ORPLC_INFO>");
				            		String foodMade = line.substring(iBegin, iEnd);
				            		foodMade = foodMade.replaceAll("<br/>", "\n");
				            		insertMap.put("orgplce", foodMade);
				            	}
				            	else if( line.indexOf("<CAL_INFO>") > -1 ){ // 칼로리
				            		iBegin = line.indexOf("<CAL_INFO><![CDATA[")+19;
				            		iEnd = line.indexOf(" Kcal]]></CAL_INFO>");
				            		String foodCal = line.substring(iBegin, iEnd);
				            		insertMap.put("dietCal", foodCal);
				            	}
				            	else if( line.indexOf("<NTR_INFO>") > -1 ){ // 나트륨 정보
				            		String foodNtr = line.replace("<NTR_INFO><![CDATA[", "").replace("]]></NTR_INFO>", "");
				            	}
				            	else if( line.indexOf("</row>") > -1 ){ // 1개의 데이터 가공 완료
				            		
				            		insertMap.put("sysId", sysID);
									insertMap.put("imageId", "");
									
									commonService.insertQuery("sch_di_diet.insertDietCrawling", insertMap);
				            		
									//사용한 객체 초기화
									insertMap = new HashMap<String, Object>();
				            	}
				            }else{
				            	/*
				            	 * INFO-000 : 정상처리
				            	 * INFO-300 : 관리자에 의해 인증키 사용 제한
				            	 * INFO-200 : 해당하는 데이터 없음
				            	 * ERROR-300 : 필수 값 누락
				            	 * ERROR-290 : 인증키 유요하지 않음
				            	 * ERROR-310 : 해당 서비스를 찾을 수 없음
				            	 * ERROR-333 : 요청위치 값의 타입이 유효하지 않음
				            	 * ERROR-336 : 데이터 요청은 한번에 최대 1,000건을 넘을 수 없음
				            	 * ERROR-337 : 트래픽 제한
				            	 * ERROR-500 : 서버오류
				            	 * ERROR-600 : 데이터베이스 연결 오류
				            	 * ERROR-601 : SQL문장 오류
				            	 */
				            	
				            	if( line.indexOf("INFO-000") > -1 ){  
				                	check = true;
				                	System.out.println(year+"년 "+month+"월 식단이 등록되었습니다.");
			        				resultMap.put("result", "succ");
				                	
				                }else if( line.indexOf("INFO-300") > -1 ){
				                	System.out.println("관리자에 의해 인증키 사용이 제한되었습니다.\n관리자에게 문의해주세요.\n(나이스 교육정보 개방 포털 문의)");
				                	break;
				                }else if( line.indexOf("INFO-200") > -1 ){
				                	System.out.println(year+"년 "+month+"월 데이터가 없습니다.");
				                	resultMap.put("result", "noData");
				                	break;
				                }else if( line.indexOf("ERROR-300") > -1 ){
				                	System.out.println("필수 값이 누락되어 있습니다.\n관리자에게 문의해주세요.");
				                	break;
				                }else if( line.indexOf("ERROR-290") > -1 ){
				                	System.out.println("인증키가 유효하지 않습니다.\n관리자에게 문의해주세요.\n(나이스 교육정보 개방 포털 인증키 신청)");
				                	break;
				                }else if( line.indexOf("ERROR-310") > -1 ){
				                	System.out.println("해당하는 서비스를 찾을 수 없습니다.\n관리자에게 문의해주세요.");
				                	break;
				                }else if( line.indexOf("ERROR-333") > -1 ){
				                	System.out.println("요청위치 값의 타입이 유효하지 않습니다.\n관리자에게 문의해주세요.\n");
				                	break;
				                }else if( line.indexOf("ERROR-336") > -1 ){
				                	System.out.println("데이터요청은 한번에 최대 1,000건을 넘을 수 없습니다.\n관리자에게 문의해주세요.");
				                	break;
				                }else if( line.indexOf("ERROR-337") > -1 ){
				                	System.out.println("일별 트래픽 제한을 넘은 호출입니다. 오늘은 더이상 호출할 수 없습니다.");
				                	break;
				                }else if( line.indexOf("ERROR-500") > -1 ){
				                	System.out.println("나이스 교육정보 개방 포털 서버 오류입니다.");
				                	break;
				                }else if( line.indexOf("ERROR-600") > -1 ){
				                	System.out.println("나이스 교육정보 개방 포털 데이터베이스 연결 오류입니다.");
				                	break;
				                }else if( line.indexOf("ERROR-601") > -1 ){
				                	System.out.println("나이스 교육정보 개방 포털 오류 입니다.(SQL)");
				                	break;
				                }
				            }
				        }
					} catch (IOException e) {
						log.error("식단일정 크롤링에 실패하였습니다.", e.getCause());
						resultMap.put("result", "fail");
						count = -1;
					}
				} catch (IOException e) {
					log.error("식단일정 크롤링에 실패하였습니다.", e.getCause());
					resultMap.put("result", "fail");
					count = -1;
				} finally {
				    if (con != null) {
				        con.disconnect();   // HttpURLConnection 연결 해제
				    }
				}
			
		} catch(IOException e) {
			log.error("식단일정 크롤링에 실패하였습니다.", e.getCause());
			resultMap.put("result", "fail");
			count = -1;
		} catch(Exception e) {
			log.error("식단일정 크롤링에 실패하였습니다.", e.getCause());
			resultMap.put("result", "fail");
			count = -1;
		} finally {
			//if(isr!=null){ try{ isr.close(); }catch(IOException e){}catch(Exception e){}finally{ isr=null; } }
			//if(br!=null){ try{ br.close(); }catch(IOException e){}catch(Exception e){}finally{ br=null; } }
			
			PrintWriter out = null;
			out = response.getWriter();
			response.setCharacterEncoding("utf-8");
			
			Gson json = new Gson();
			out.print(json.toJson(resultMap));
			
			out.flush();
			out.close();
		}
	}
	
	public String insertAllHistPage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) throws IOException, SQLException  {
		
		
		Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    	Map<String, Object> appleInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
		
    	// 메뉴 아이디 호출
    	model.addAttribute("mi", request.getAttribute("currMenuId"));
    	String str = "0,1,2,11,12,13";
    	String item[] = str.split(",");
    	boolean isAuth = false;
    	
		// 메뉴 접근권한 체크
    	if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, accessMenuTy)) {
			return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");
			
		} else {
	    	/*사용가능한 권한 체크*/
	    	if (loginInfo != null) {
		    	if(item.length > 0){
		    		for(int i=0; i<item.length; i++){
		    			if((appleInfo !=null && CommonAuth.hasAdminAuth(appleInfo)) || CommonAuth.hasAuth(loginInfo,sysID,item[i])){
		    				isAuth = true;
		    	    	}
		    		}
		    	}
		    	if(isAuth){
		    		commonMap.put("sysId",sysID);
		    		List<Map<String, Object>> dietTyList = commonService.selectList("sch_di_diet.selectDietTyList", commonMap.getMap());
		    		model.addAttribute("dietTyList",dietTyList);
		    		model.addAttribute("retMap",commonMap.getMap());
		    		model.addAttribute("content","/nfu/sch/co/dv/dietAllInsert.jsp");
		    		
		    	}else{
		    		return CommonUtil.alertException(response, "접근권한이 없습니다.");
		    	}
		    	
		    	
		    	
	    	}else{
	    		return CommonUtil.alertException(response, "접근권한이 없습니다.");
	    	}
		
		
		}
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	public void dwldAcsForm(CommonMap paramMap, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap)
			throws IOException, SQLException {

		/*
		 * 파일경로 : filePath 파일이름 : fileName
		 */
		String filePath = Objects.toString(WebFilterUtil.getFilePathFilter(globalsProperties.getProperty("Globals.schFileStorePath") + "/ap/di/DietInfo.xlsx"), "");		
		String fileName = Objects.toString("DietInfo.xlsx", "");
		File file = new File(filePath);
		
		List<Map<String,String>> dietList = null;
		List<Map<String, Object>> dietTyList = commonService.selectList("sch_di_diet.selectDietTyList", commonMap.getMap()); // 식단 타입 
		
		String dietTySeq = (String) commonMap.get("dietTySeq");
		
		if(dietTySeq.equals("lunch")){ // 중식
			dietTySeq = dietTyList.get(0).get("dietTySeq").toString();
			commonMap.put("dietTySeq", dietTySeq);
				
		}else if(dietTySeq.equals("dinner")){ // 석식
				dietTySeq = (String) dietTyList.get(1).get("dietTySeq").toString();
				commonMap.put("dietTySeq", dietTySeq);
				
		}else { // 조식
				dietTySeq = (String) dietTyList.get(2).get("dietTySeq").toString();
				commonMap.put("dietTySeq", dietTySeq);
		}
		
		try {
			dietList = commonService.selectList("sch_di_diet.selectDietExcel", commonMap.getMap());
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "downloadDietFile");
		}
		
		// 데이터 존재할때
		if(dietList!=null){
			
			try (FileInputStream fileIn = new FileInputStream(file)) {
				
				XSSFWorkbook workbook = new XSSFWorkbook(fileIn);
				// 워크시트 생성
				XSSFSheet sheet = workbook.getSheetAt(0);
				// 행 생성
				XSSFRow row;
				// 셀 생성
				XSSFCell cell;
				// 스타일
				CellStyle cellStyle0 = workbook.createCellStyle();
				cellStyle0.setAlignment(HorizontalAlignment.CENTER); // 정렬
				cellStyle0.setVerticalAlignment(VerticalAlignment.CENTER);
				Font font0 = workbook.createFont(); // 글꼴
				font0.setFontName("맑은고딕");
				cellStyle0.setFont(font0);
				cellStyle0.setBorderTop(BorderStyle.THIN); // 테두리
				cellStyle0.setBorderLeft(BorderStyle.THIN);
				cellStyle0.setBorderRight(BorderStyle.THIN);
				cellStyle0.setBorderBottom(BorderStyle.THIN);
				cellStyle0.setWrapText(true);

				for(int i=0; i < dietList.size(); i++){

					EgovMap egovMap = (EgovMap)dietList.get(i);
					String dietDate = AddonUtil.nvlEmpty(""+egovMap.get("dietDate"));
					String dietCn = AddonUtil.nvlEmpty(""+egovMap.get("dietCn"));
					String orgplce = AddonUtil.nvlEmpty(""+egovMap.get("orgplce"));
					String dietCal = AddonUtil.nvlEmpty(""+egovMap.get("dietCal"));
					
					row = sheet.createRow(i+1);//다음 열을 만들어서

					cell = row.createCell(0);// 열의 첫번쨰 칸을 넣고
					cell.setCellValue(dietDate);
					cell.setCellStyle(cellStyle0);

					cell = row.createCell(1);
					cell.setCellValue(dietCn);
					cell.setCellStyle(cellStyle0);

					cell = row.createCell(2);
					cell.setCellValue(orgplce);
					cell.setCellStyle(cellStyle0);

					cell = row.createCell(3);
					cell.setCellValue(dietCal);
					cell.setCellStyle(cellStyle0);
					
				}
				
				try {
					String header = request.getHeader("User-Agent");
					String web = "MSIE";

					if (header.contains("Chrome"))
						web = "Chrome";
					else if (header.contains("Opera"))
						web = "Opera";
					else if (header.contains("Firefox"))
						web = "Firefox";

					String docName = fileName;
					response.setHeader("Content-Disposition", "attachment; filename=" + URLEncoder.encode(docName, "UTF-8").replaceAll("\\+", "%20") + ";");

					if (web.contains("Firefox")) {
						docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
						response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + "\"");
					} else if (web.contains("Opera")) {
						docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
						response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + "\"");
					} else if (header.contains("Chrome")) {
						docName = new String(fileName.getBytes("UTF-8"), "ISO-8859-1");
						response.setHeader("Content-Disposition", "attachment; filename=\"" + docName + "\"");
					}

					String mimetype = "application/vnd.ms-excel";

					response.setContentType(mimetype);

					OutputStream outputStream = response.getOutputStream();

					workbook.write(outputStream);
					workbook.close();

					outputStream.flush();
					outputStream.close();
					
				} catch (IOException e) {
					CommonLog.debug(e, this.getClass(), "downloadDietFile");
				}
				
			}catch (IOException e) {
				CommonLog.debug(e, this.getClass(), "downloadDietFile");
			}catch (Exception e) {
				CommonLog.debug(e, this.getClass(), "downloadDietFile");
			}
			
		} else {
			//데이터가 없을때
			if (!"".equals(filePath)) {
				String mimetype = "application/octet-stream";

				response.setContentType(mimetype);

				OutputStream out = null;
				FileInputStream fis = null;

				try {

					setDisposition(fileName, request, response);
					out = response.getOutputStream();
					fis = new FileInputStream(filePath);
					FileCopyUtils.copy(fis, out);

				} catch (IOException e) {
					CommonLog.debug(e, this.getClass(), "downloadHmHistFile");
				} finally {

					if (fis != null) {
						try {
							fis.close();
							out.flush();
						} catch (IOException e) {
							log.error(e.getMessage());
						}
					}

				}

			} else {
				CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
				return;
			}
		}
	}
	
	/**
	 * 브라우저 세팅
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 */
	protected void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response)
			throws IOException {

		String browser = CommonUtil.getBrwsr(request);

		String dispositionPrefix = "attachment; filename=";
		String encodedFilename = null;

		if (browser.equals("IE")) {
			encodedFilename = URLEncoder.encode(filename, "UTF-8").replaceAll("\\+", "%20");

		} else if (browser.equals("Firefox")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";

		} else if (browser.equals("Opera")) {
			encodedFilename = "\"" + new String(filename.getBytes("UTF-8"), "8859_1") + "\"";

		} else if (browser.equals("Chrome")) {
			StringBuffer sb = new StringBuffer();

			for (int i = 0; i < filename.length(); i++) {
				char c = filename.charAt(i);

				if (c > '~') {
					sb.append(URLEncoder.encode(String.valueOf(c), "UTF-8"));
				} else {
					sb.append(c);
				}
			}
			encodedFilename = sb.toString();

		} else {
			throw new IOException("Not supported browser");
		}

		response.setHeader("Content-Disposition", dispositionPrefix + "\"" + encodedFilename + "\"");

		if ("Opera".equals(browser)) {
			response.setContentType("application/octet-stream;charset=UTF-8");
		}
	}
	
	public void insertHistAllForm(HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
		
		try {
				List<Map<String, Object>> dietList = null;
				int ret = 0;

				//파일 업로드
				if ( commonMap.get("fileName") == null ) {
					CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
					return;

				} else {

					String fileName = (String) commonMap.get("fileName");
					String filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);

					if ( !filesExt.equals("xlsx") ) {
 						CommonUtil.alertException(response, "올바른 양식이 아닙니다.\n일괄등록양식을 확인해주세요.");
 						return;

 					} else {
 						// 파일 업로드
 						String fileExtFolder = "di";// 파일 확장 폴더
 						commonMap.put("fileExtFolder", fileExtFolder);
 						commonMap.put("fileSavePath", "common");

 						MultipartRequest multipartReq = (MultipartRequest) request;
 						List<Map<String, Object>> fileList = null;
 						fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commonMap.getMap());
 						
 						
 						// 첨부파일업로드
 						String fileId = "";
 						// 파일 정보 DB 입력
 						if (fileList.size() > 0) {

 							//파일 아이디 조회
 							fileId = (String) commonService.selectObject("sch_cmm_file.selectfileId", commonMap.getMap());
 							commonMap.put("fileId", fileId);

 							//팝업 첨부파일 아이디 설정
 							commonMap.put("pssrpWinAditCol2", fileId);

 							//파일 그룹 정보 입력
 							commonService.insertQuery("sch_cmm_file.fileMasterInsert", commonMap.getMap());

 							// 파일 디테일 테이블 입력
 							for (int i = 0; i < fileList.size(); i++) {
 								
 								commonMap.putAll((Map<? extends String, ? extends Object>) fileList.get(i));

 								// 파일 PATH 세팅
 								String fileStreCours = fileList.get(i).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
 								commonMap.put("fileStreCours", fileStreCours); 

 								commonService.insertQuery("sch_cmm_file.fileDetailInsert", commonMap.getMap());
 							}
 							
 							Map fileMap = (Map)fileList.get(0);
 							String filePath = (String)fileMap.get("fileStreCours");
 							
 							//경로 필터링
 							filePath = WebFilterUtil.getFilePathFilter(filePath);
 							
 							//엑셀 파일 읽기
 							List<Map<String,String>> xlsxList = xlsxToList(response, filePath);
 							
 							Map xlsxMap = new HashMap(); 
 							
 							if ( xlsxList.size() > 0 ) {
	 								String year = CommonUtil.getYear();
	 								String month = AddonUtil.nvlEmpty(""+commonMap.get("dietMonth"));
	 								if(!month.equals("")){
	 								String monthFirst = CommonUtil.getFristDay(Integer.parseInt(year), Integer.parseInt(month));
	 								commonMap.put("monthFirst", monthFirst);
	 								String monthEnmt = CommonUtil.getLastDay(Integer.parseInt(year), Integer.parseInt(month));
	 								commonMap.put("monthEnmt", monthEnmt);
	 								//해당 월 데이터 삭제
	 								commonService.deleteQuery("sch_di_diet.deleteDietInfoAll", commonMap.getMap());
	 								}
 								for ( int xl = 0 ; xl < xlsxList.size() ; xl++ ) {
 									
 									xlsxMap = (Map)xlsxList.get(xl);
 									xlsxMap.put("sysId", commonMap.get("sysId"));
 									xlsxMap.put("dietTySeq", commonMap.get("dietTySeq"));
 									
 									ret += commonService.insertQuery("sch_di_diet.insertDietInfo", xlsxMap);
 								}
 							} else {
 								ret = 0;
 							}
 						} else {
 							CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
 							return;
 						}
 					}
				}

				//결과값 설정
				if ( ret != 0 ) {
					commonMap.put("resultAt", "Y");

				} else {
					commonMap.put("resultAt", "N");
				}

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[insertHistAllForm] " + e.getClass().getName() + " " + e.getMessage());
		} catch (SQLException e) {
			log.debug(this.getClass().getName() + "[insertHistAllForm] " + e.getClass().getName() + " " + e.getMessage());
		}

		PrintWriter out = null;
		Gson gson = new Gson();
		String json = gson.toJson(commonMap.getMap());

		try {

			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[insertHistAllForm] " + e.getClass().getName() + " " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	}
	
	/**
	 * XLSX 파일을 분석
	 * @param filePath
	 * @return
	 */
	protected List xlsxToList(HttpServletResponse response, String filePath) {
		List xlsxList = new ArrayList();
		Map listMap = new HashMap();
		
		try (FileInputStream fis = new FileInputStream(filePath);
			 XSSFWorkbook workbook = new XSSFWorkbook(fis)) {
			
			int rowindex= 0;
			int columnindex= 0;

			//시트 수 (첫번째에만 존재하므로 0)
			//만약 각 시트를 읽기위해서는 FOR문을 한번더 돌려준다
			XSSFSheet sheet=workbook.getSheetAt(0);

			//행의 수
			int rows= sheet.getLastRowNum();
			for( rowindex = 1; rowindex <= rows; rowindex++ ) {
				
				//행을읽는다
				XSSFRow row = sheet.getRow(rowindex);
				if ( row == null ) {
					break;

				} else {
					
					//셀의 수
					int cells=row.getLastCellNum();
					for( columnindex=0; columnindex < cells; columnindex++ ){
						
						//셀값을 읽는다
						XSSFCell cell = row.getCell(columnindex);
						String value = "";

						if ( cell == null ) {
							value = "";

						} else {

							//타입별로 내용 읽기
							switch (cell.getCellType()){
							case FORMULA:
								value=cell.getCellFormula();
								break;
							case NUMERIC:
								if( DateUtil.isCellDateFormatted(cell)) {
									Date date = cell.getDateCellValue();
									value = new SimpleDateFormat("yyyy/MM/dd").format(date);
								}else{
									value = cell.getNumericCellValue()+"";
								}
								break;
							case STRING:
								value=cell.getStringCellValue()+"";
								break;
							case BLANK:
								value=cell.getBooleanCellValue()+"";
								break;
							case ERROR:
								value=cell.getErrorCellValue()+""; 
								break;
							}

						}

						//식단일
						if ( columnindex == 0 ) {
							
							if (value.equals("") || value.equals("false")) {
								listMap.clear();
								break;

							} else {
								
								value = value.trim();
								listMap.put("dietDate", value);
								value = "";
							}
							System.out.println("");
							//식단 내용
						}  else if ( columnindex == 1) {
						
							if (value.equals("") || value.equals("false")) {
								listMap.clear();
								break;

							} else {
								value = value.trim().replaceAll(",","\n");
								listMap.put("dietCn", value);
							}

						} else if ( columnindex == 2 ){
							
							if (value.equals("") || value.equals("false")) {
								listMap.put("orgplce", "");
								
							} else {
								value = value.trim();
								listMap.put("orgplce", value);
								value = "";
							}
		
						}else if ( columnindex == 3 ){
								if (value.equals("") || value.equals("false")) {
									listMap.put("dietCal", "");
									

						} else {
								value = value.trim();
								listMap.put("dietCal", value);
								value = "";
								
								}
						}else {
							break;
						}
					}
					
					//리스트에 엑셀 파일 값 설정
					if ( !listMap.isEmpty() ) {
						xlsxList.add(listMap);
						listMap = new HashMap();
						
					} else {
						return xlsxList;
					}

				}

			}

		} catch (IOException e) {
			log.debug(this.getClass().getName() + "[xlsxToList] " + e.getClass().getName() + " " + e.getMessage());
		}

		return xlsxList;
	}
	
	public String dietWeekInsertPage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		
		try {	
		String str = "0,1,2,11,12,13";
    	String item[] = str.split(",");
    	boolean isAuth = false;
		
    	// 사용자 정보 호출
		Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    	
		// 오늘날짜 가져오기
		String today = CommonUtil.getDate();
		commonMap.put("beginDt", today);
		
		// 메뉴 접근권한 체크
    	if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, accessMenuTy)) {
    		// ajax 결과값 설정
			return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");
		} else {
	    	/*사용가능한 권한 체크*/
	    	if (SSuserInfo != null) {
		    	if(item.length > 0){
		    		for(int i=0; i<item.length; i++){
		    			if(CommonAuth.hasAuth(SSuserInfo,sysID,item[i])){
		    				isAuth = true;
		    	    	}
		    		}
		    		if(isAuth){
		    			// 식단 구분 리스트 조회
		    			List<Map<String, Object>> dietTyList = commonService.selectList("sch_di_diet.selectDietTyList",commonMap.getMap());
		    			
		    			if (dietTyList.size() > 0) {
		    				for (int i = 0; i < dietTyList.size(); i++) {
		    					// 식단구분 불러올 순서값 설정
		    					if (commonMap.get("dietTy") == "") {
		    						String dietTy = dietTyList.get(0).get("dietTy").toString();
		    						commonMap.put("dietTy", dietTy);
		    					}
		    				}
		    				commonMap.put("dietTyList", dietTyList);
		    			}
		    			if(commonMap.get("schDt") == null) {
		    				commonMap.put("schDt", today);
		    			}
		    			commonMap.put("sysId", sysID);
		    			
		    			Map resultWeekMap = commonService.selectMap("sch_di_diet.selectDietWeekDayData", commonMap.getMap());
	    				commonMap.put("schStDt", resultWeekMap.get("sun"));
		    			commonMap.put("schEdDt", resultWeekMap.get("sat"));
						List<String> resultWeekList = new ArrayList<>();
						resultWeekList.add(0, (String)resultWeekMap.get("sun"));
						resultWeekList.add(1, (String)resultWeekMap.get("mon"));
						resultWeekList.add(2, (String)resultWeekMap.get("tue"));
						resultWeekList.add(3, (String)resultWeekMap.get("wed"));
						resultWeekList.add(4, (String)resultWeekMap.get("thu"));
						resultWeekList.add(5, (String)resultWeekMap.get("fri"));
						resultWeekList.add(6, (String)resultWeekMap.get("sat"));
						
						List resultWeekDietList = commonService.selectList("sch_di_diet.selectWeekDietList", commonMap.getMap());
						
						model.addAttribute("resultWeekMap", resultWeekMap);
						model.addAttribute("resultWeekList", resultWeekList);
						model.addAttribute("resultWeekDietList", resultWeekDietList);
		    		}else{
		    			return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");
		    		}
		    	}
	    	}
		}
		} catch (IOException e) {
			log.debug(" DvDietViewController[selectDietManage] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" DvDietViewController[selectDietManage] SQLException : " + e.getMessage());
		}

		model.addAttribute("content", "nfu/sch/co/dv/dietWeekInsert.jsp");
		model.addAttribute("diMap", commonMap.getMap());
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	public void dietWeekInsert(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
			ModelMap model) {
		try {
			
			// 시스템 아이디 설정
			String sysId = "";
			if (commonMap.get("sysId") != null) {
					sysId = (String) commonMap.get("sysId");
			} else {
				commonMap.put("resultAt", "N");
			}
			
			String str = "0,1,2,11,12,13";
	    	String item[] = str.split(",");
	    	boolean isAuth = false;
	    	
			// 사용자 정보 호출
			Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			
			// 메뉴 접근권한 체크
	    	if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, accessMenuTy)) {
	    		// ajax 결과값 설정
				commonMap.put("resultAt", "N");
				
			} else {
		    	/*사용가능한 권한 체크*/
		    	if (SSuserInfo != null) {
			    	if(item.length > 0){
			    		for(int i=0; i<item.length; i++){
			    			if(CommonAuth.hasAuth(SSuserInfo,sysID,item[i])){
			    				isAuth = true;
			    	    	}
			    		}
			    		if(isAuth){
			    			commonMap.put("schStDt", commonMap.get("schStDt"));
			    			commonMap.put("schEdDt", commonMap.get("schEdDt"));
			    			//식단 상세  조회
		    				MultipartRequest multipartReq = (MultipartRequest) request;
		    				
		    				// 식단 구분 입력 ( 초기 상태 )
		    				if (commonMap.get("dietAddTy").toString().equals("N") && commonMap.get("dietTySeq").toString().equals("N")) {
		    					commonService.insertQuery("sch_di_diet.insertDietTyInfo", commonMap.getMap());
		    					Map<String, Objects> tySeqInfo = commonService.selectMap("sch_di_diet.selectSeqDietTy", commonMap.getMap());
		    					commonMap.put("dietTySeq", tySeqInfo.get("currval"));
		    				}
			    			
		    				// 해당 주간 데이터삭제
		    				commonService.deleteQuery("sch_di_diet.deleteWeekDietInfo", commonMap.getMap());
							
							// 식단정보입력
							for(int i = 0 ; i < 7 ; i++) {
								if(commonMap.get("dietCn"+Integer.toString(i)) == null || commonMap.get("dietCn"+Integer.toString(i)).equals("")) {
									continue;
								}
								CommonMap tmpMap = new CommonMap();
								tmpMap.put("sysId", sysId);
								tmpMap.put("dietTySeq", commonMap.get("dietTySeq"));
								tmpMap.put("dietDate", commonMap.get("dietDate"+Integer.toString(i)));
								tmpMap.put("dietCn", commonMap.get("dietCn"+Integer.toString(i)));
								tmpMap.put("dietCal", commonMap.get("dietCal"+Integer.toString(i)));
								tmpMap.put("orgplce", commonMap.get("orgplce"+Integer.toString(i)));
				    			commonService.insertQuery("sch_di_diet.insertDietInfo", tmpMap.getMap());
				    			tmpMap.clear();
		    				}
			    			// ajax 결과값 설정
			    			commonMap.put("resultAt", "Y");
			    		}
			    	}
		    	}
			}
		} catch (IOException e) {
			log.debug(" DvDietViewController[insertDietInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" DvDietViewController[insertDietInfo] SQLException : " + e.getMessage());
		}

		PrintWriter out = null;
		response.setCharacterEncoding("utf-8");
		Gson gson = new Gson();
		String json = gson.toJson(commonMap.getMap());
		
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			log.debug(" DvDietViewController[insertDietInfo - out.print(json)] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	}
}
