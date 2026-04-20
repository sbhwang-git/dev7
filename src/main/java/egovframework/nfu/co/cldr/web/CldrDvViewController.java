package egovframework.nfu.co.cldr.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Properties;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.mybatis.spring.MyBatisSystemException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartRequest;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonFileService;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonMenuAccess;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;
import egovframework.nfu.utlsch.WebFilterUtil;

/**
 * Class Name : CldrDvViewController.java Description : 식단관리 뷰 컨트롤러 Modification
 * Information
 *
 * 수정일 수정자 수정내용 ----------- ---------- --------------------------- 2019.06.03.
 * kmy 최초 생성
 *
 *
 * @author kmy
 * @created 2019.06.03
 * @version 1.0
 */

@Controller
public class CldrDvViewController {

	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
	private CommonService commonService;

	@Resource(name = "commonFileService")
	CommonFileService commonFileService;

	@Resource(name = "globalsProperties")
	private Properties globalsProperties;

	@Autowired
	private CommonMenuAccess commonMenuAccess;
	
	/**
	 * 식단관리 뷰 (사용자들 홈페이지에 출력)
	 * 
	 * @param request
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/dv/cldr/webSelectDvCalendarView.do")
	public String webSelectDvCalendarView(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonmap, ModelMap model) {
		
		Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		String str = "0,1,2,11,12,13";
		String item[] = str.split(",");
		boolean isAuth = false;
		
		/*사용가능한 권한 체크*/
		if (loginInfo != null) {
			if(item.length > 0){
				for(int i=0; i<item.length; i++){
					if(CommonAuth.hasAuth(loginInfo,sysID,item[i])){
						isAuth = true;
					}
				}
			}
		}
		
		model.addAttribute("isAuth",isAuth);
		model.addAttribute("content", "nfu/sch/co/dv/webDietCalendarView.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	
	/**
	 * 식단달력
	 * 
	 * @param model
	 * @param commonMap
	 * @return jsp
	 */		
	@SuppressWarnings("unchecked")
	@RequestMapping(value = "/{ctx}/dv/cldr/webDietCalendar.do")
	public String webDietCalendar(CommonMap commonMap, Model model, @PathVariable("ctx") String sysId) {
	
		commonMap.put("sysId", sysId);
		model.addAttribute("sysId", sysId);

		String date = (String) commonMap.get("date");

		Calendar calendar = Calendar.getInstance();

		if (date != null && !"".equalsIgnoreCase(date)) {
			String[] arrDate = date.split("/");
			calendar.set(Integer.parseInt(arrDate[0]), Integer.parseInt(arrDate[1]) - 1, Integer.parseInt(arrDate[2]));
		} else {
			SimpleDateFormat sdFormat = new SimpleDateFormat("yyyy/MM/dd");
			date = sdFormat.format(calendar.getTime());
		}
		
		commonMap.put("dateFirst", date.substring(0, 7) + "/01");
		commonMap.put("dateEnmt", date.substring(0, 7) + "/31");
		
		model.addAttribute("monthFirst", commonMap.get("dateFirst"));
		model.addAttribute("monthEnmt", commonMap.get("dateEnmt"));
		
		List dietList = new ArrayList();
		try {
			
			// 식단 구분 리스트 조회
			commonMap.put("sysId", sysId);
			List<Map<String, Object>> dietTyList = commonService.selectList("sch_di_diet.selectDietTyList", commonMap.getMap());
			
			if ( dietTyList.size() > 0) {
				 for ( int i = 0; i < dietTyList.size(); i++) {
					
					// 식단구분 불러올 순서값 설정
					if ( commonMap.get("dietTy") == null) {
						 String dietTy = dietTyList.get(0).get("dietTy").toString();
						 commonMap.put("dietTy", dietTy);
					}
				}
				 commonMap.put("dietTyList", dietTyList);
				 
				 if (commonMap.get("dietTySeq") != null){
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
				 }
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
			}
		} catch (SQLException | IOException | MyBatisSystemException e) {
			CommonLog.debug(e, this.getClass(), "calendar");
		}

		model.addAttribute("dietList", dietList);
		model.addAttribute("diMap", commonMap.getMap());
		model.addAttribute("date", date);

		return "nfu/sch/co/dv/webDvCalendar";
	}
	
	/**
	 * 식단입력페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	@RequestMapping(value="/{ctx}/dv/cldr/webDietInsertPage.do")
	public String webDietInsertPage( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
		// 사용가능한 권한 체크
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
	    	if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, "LINK")) {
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
				log.debug(" CldrDvViewController[selectDietManage] IOException : " + e.getMessage());
			} catch (SQLException e) {
				log.debug(" CldrDvViewController[selectDietManage] SQLException : " + e.getMessage());
			}
		model.addAttribute("content", "nfu/sch/co/dv/webDietInsert.jsp");
		model.addAttribute("diMap", commonMap.getMap());
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	/**
	 * 식단 입력
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping("/{ctx}/dv/cldr/webInsertDietInfo.do")
	@ResponseBody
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
	    	if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, "LINK")) {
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
			log.debug(" CldrDvViewController[insertDietInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" CldrDvViewController[insertDietInfo] SQLException : " + e.getMessage());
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
			log.debug(" CldrDvViewController[insertDietInfo - out.print(json)] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	}
	
	/**
	 * 식단관리 뷰 상세조회 (사용자들 뷰 페이지 )
	 * 
	 * @param request
	 * @param response
	 * @param commonmap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/dv/cldr/webDietDetailView.do")
	public String selectDietDetailView(@PathVariable("ctx") String sysID, HttpServletRequest request,
			HttpServletResponse response, CommonMap commonmap, ModelMap model) {
		
		String str = "0,1,2,11,12,13";
    	String item[] = str.split(",");
    	boolean isAuth = false;
		
    	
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
				Map dietInfo = commonService.selectMap("sch_di_diet.selectDietInfo", commonmap.getMap());
				model.addAttribute("mi", request.getAttribute("currMenuId"));
	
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
					
					model.addAttribute("dietInfo", dietInfo);
			    }
				
			} catch (IOException e) {
				log.debug(" CldrDvViewController[selectDietDetailView] IOException : " + e.getMessage());
			} catch (SQLException e) {
				log.debug(" CldrDvViewController[selectDietDetailView] SQLException : " + e.getMessage());
			}
			model.addAttribute("content", "nfu/sch/co/dv/webDietDetailView.jsp");
			model.addAttribute("diMap", commonmap.getMap());
		
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
	
	/**
	 * 식단관리 수정 페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/dv/cldr/webDietUpdatePage.do")
	public String webdietUpdatePage(@PathVariable("ctx") String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,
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
    	if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, "LINK")) {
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
							if( dietInfo.get("dietCn") != null ){
								dietInfo.put("dietCn", CommonUtil.getTextareaPrint(dietInfo.get("dietCn").toString()) );
							}
							//원산지 체크	
							if( dietInfo.get("orgplce") != null ){
								dietInfo.put("orgplce", CommonUtil.getTextareaPrint(dietInfo.get("orgplce").toString()) );
							}
							
							model.addAttribute("dietInfo", dietInfo);
					    }
		    			
		    			
		    			
		    		}else{
		    			return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");
		    		}
		    	}
	    	}
		}
		} catch (IOException e) {
			log.debug(" CldrDvViewController[selectDietManage] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" CldrDvViewController[selectDietManage] SQLException : " + e.getMessage());
		}

		model.addAttribute("content", "nfu/sch/co/dv/webDietModifyView.jsp");
		model.addAttribute("diMap", commonMap.getMap());
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	
	/**
	 * 식단 일괄등록 페이지
	 * 
	 * @param commonMap
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/{ctx}/dv/cldr/webInsertAllDietPage.do")
	public String webInsertAllDietPage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model)  {
		
		
		commonMap.put("sysId",sysID);
		model.addAttribute("retMap",commonMap.getMap());
		model.addAttribute("content","/nfu/sch/co/dv/webDietAllInsert.jsp");
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}
	
	
	
    /**
	 * 식단 수정
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping("/{ctx}/dv/cldr/webUpdateDietInfo.do")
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
	    	if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, "LINK")) {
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
			
		} catch (IOException e) {
			log.debug(" CldrDvViewController[updateDietInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" CldrDvViewController[updateDietInfo] SQLException : " + e.getMessage());
		}

		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(commonMap.getMap());
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(" CldrDvViewController[updateDietInfo] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	}
	
	
	/**
	 * 식단 삭제
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return @
	 */
	@RequestMapping(value = "/{ctx}/dv/cldr/webDeleteDietInfo.do")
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
	    	if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, "LINK")) {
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
			log.debug(" CldrDvViewController[deleteDietInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" CldrDvViewController[deleteDietInfo] SQLException : " + e.getMessage());
		}
		
		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(commonMap.getMap());
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(" CldrDvViewController[deleteDietInfo] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	}
}



