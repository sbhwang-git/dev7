package egovframework.nfu.ad.rf.service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.egovframe.rte.fdl.cmmn.EgovAbstractServiceImpl;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.PathVariable;

import com.google.gson.Gson;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonHoliday;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@SuppressWarnings({"rawtypes", "unchecked"})
@Service("RfRentFcltsSchService")
public class RfRentFcltsSchServiceImpl extends EgovAbstractServiceImpl implements RfRentFcltsSchService {
	Logger log = Logger.getLogger(this.getClass());

    @Resource(name = "commonService")
    private CommonService commonService;
    
    private static final String[] useCrawAuthor = new String[]{"0", "1", "2", "14"};
    
    public String rentSchedulView( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	commonmap.put("sys_id",sysID);
		String sch_date = AddonUtil.nvlEmpty(""+commonmap.get("sch_date"),CommonUtil.getDate());
		commonmap.put("sch_date",sch_date);	
		String sch_view = AddonUtil.nvlEmpty(""+commonmap.get("sch_view"),"month");
		commonmap.put("sch_view",sch_view);	
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		//String fcltsNm = "" ;
		if(commonmap.get("monthFirst") == null){
			model.addAttribute("monthFirst", CommonUtil.getMonthFirst());
		}else{
			model.addAttribute("monthFirst", commonmap.get("monthFirst"));
		}
		
		if(commonmap.get("monthFirst") == null  ){//평상시, 메뉴를 통한 접근
			model.addAttribute("monthEnmt", CommonUtil.getMonthEnmt());
		} else if(commonmap.get("monthFirst") != null) {//날짜 입력 했을때
			String bgnde = (String) commonmap.get("monthFirst");
			String [] bgndeSplit = bgnde.split("/");
			String year = bgndeSplit[0];
			String month = bgndeSplit[1];				
			String monthEnmt = CommonUtil.getLastDay(Integer.parseInt(year), Integer.parseInt(month));
			model.addAttribute("monthEnmt", monthEnmt);
		}
		
		//홈페이지 운영자 권한
		if(CommonAuth.hasAuthOnlyCode(userInfo, "1") || CommonAuth.hasAuthOnlyCode(userInfo, "2") || CommonAuth.hasSuperAuth(userInfo)){
			request.setAttribute("homeAdminAuth","Y");
		}else{
			request.setAttribute("homeAdminAuth","N");
		}

    	try {   
    		if(commonmap.get("fclts_seq") == null){
    			commonmap.put("fclts_seq", 0);
    		}
    		//신청내역 조회(사용자별)
    		if(userInfo != null){
    			commonmap.put("regId", ""+userInfo.get("mberId"));    		
		    	List<Map<String,Object>> rentPersonList = commonService.selectList("sch_rf_rentfclts.selectRentPersonList", commonmap.getMap());
		    	List<Map<String,Object>> selectRentHist = commonService.selectList("sch_rf_rentfclts.selectRentHist", commonmap.getMap());
		    	model.addAttribute("rentPersonList", rentPersonList);
		    	model.addAttribute("selectRentHist", selectRentHist);
    		}

	    } catch (IOException e) {
			log.debug(" RfRentFcltsController[rentSchedulView] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" RfRentFcltsController[rentSchedulView] SQLException : " + e.getMessage());
		}
    	
    	model.addAttribute("content", "nfu/sch/ad/rf/rentFcltsView.jsp"); 		
    	model.addAttribute("Map", commonmap.getMap());
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    public String rentFcltsList( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	commonmap.put("sys_id",sysID);
		String sch_date = AddonUtil.nvlEmpty(""+commonmap.get("sch_date"),CommonUtil.getDate());
		commonmap.put("sch_date",sch_date);	
		String sch_view = AddonUtil.nvlEmpty(""+commonmap.get("sch_view"),"month");
		commonmap.put("sch_view",sch_view);	
		//Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		//String fcltsNm = "" ;

    	try {   
			    	List<Map<String,Object>> fcltsList = commonService.selectList("sch_rf_rentfclts.selectFcltsList", commonmap.getMap());
			    	model.addAttribute("fcltsList", fcltsList);

	    } catch (IOException e) {
			log.debug(" RfRentFcltsController[rentSchedulView] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" RfRentFcltsController[rentSchedulView] SQLException : " + e.getMessage());
		}
    	
    	model.addAttribute("content", "nfu/sch/ad/rf/rentFcltsList.jsp"); 		
    	model.addAttribute("Map", commonmap.getMap());
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    public String rentFcltsInsertView( @PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	try { 
    	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
    	Map<String, Object> sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
    	Map fcltsInfo = commonService.selectMap("sch_rf_rentfclts.selectFcltsInfo", commonmap.getMap());
		String reqstAuthorAuth = (String) fcltsInfo.get("reqstAuthor");
		
    	if(userInfo == null){
    		return CommonUtil.alertException(response, "로그인이 필요합니다.");
    	}else if(!CommonAuth.hasHomeSuperAuth(userInfo, sysID) && !CommonAuth.hasAuthForBbs(userInfo, reqstAuthorAuth, sysInfo)){
    		return CommonUtil.alertException(response, "신청대상이 아닙니다.");
    	}else{
    		model.addAttribute("fcltsInfo", fcltsInfo);
    	String sch_date = AddonUtil.nvlEmpty(""+commonmap.get("sch_date"),CommonUtil.getDate());
		commonmap.put("sch_date",sch_date);	
		String sch_view = AddonUtil.nvlEmpty(""+commonmap.get("sch_view"),"month");
		commonmap.put("sch_view",sch_view);	
		
		//String fcltsNm = "" ;
		if(commonmap.get("monthFirst") == null){
			model.addAttribute("monthFirst", CommonUtil.getMonthFirst());
		}else{
			model.addAttribute("monthFirst", commonmap.get("monthFirst"));
		}
    				//시설물정보
			    	
			    	
    	}
	    } catch (IOException e) {
			log.debug(" RfRentFcltsController[rentSchedulView] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" RfRentFcltsController[rentSchedulView] SQLException : " + e.getMessage());
		}
    	
    	
    	commonmap.put("sys_id",sysID);
    	model.addAttribute("content", "nfu/sch/ad/rf/rentFcltsInsertView.jsp"); 		
    	model.addAttribute("Map", commonmap.getMap());
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    public void ajaxSchduList(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	Gson gson = new Gson();
    	String json = "";
		String sch_date = AddonUtil.nvlEmpty(""+commonMap.get("sch_date"),CommonUtil.getDate());
		commonMap.put("sch_month",sch_date.subSequence(0, 7));  
		
		//String basicHldyAt = "";
    	List list = null;
    	try {    		
    		list = commonService.selectList("sch_rf_rentfclts.selectRentFcltsList", commonMap.getMap());
    		
    		
    	} catch (IOException e) {
    		log.debug(" RfRentFcltsController[ajaxRentFcltsList] IOException : " + e.getMessage());
    	} catch (SQLException e) {
    		log.debug(" RfRentFcltsController[ajaxRentFcltsList] SQLException : " + e.getMessage());
    	}
    	json = gson.toJson(list);
    	PrintWriter out = null;
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		log.debug(" RfRentFcltsController[ajaxRentFcltsList] IOException : " + e.getMessage());
    	} finally {
    		out.flush();
    		out.close();
    	}
    	return;
    }  
    
    public void selectRentFcltsList(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	Gson gson = new Gson();
    	String json = "";
		String sch_date = AddonUtil.nvlEmpty(""+commonMap.get("sch_date"),CommonUtil.getDate());
		commonMap.put("sch_month",sch_date.subSequence(0, 7));  
		//String basicHldyAt = "";
    	List list = null;
    	// 일정 불러오기
    	try {    		
		    String listAll = AddonUtil.nvlEmpty(""+commonMap.get("listAll"));
		    if(listAll.equals("Y")){
		    	list = commonService.selectList("sch_rf_rentfclts.selectSysRentList", commonMap.getMap());
		    }else{
		    	String bgnde = (String) commonMap.get("monthFirst");
				String [] bgndeSplit = bgnde.split("/");
				String year = bgndeSplit[0];
				String month = bgndeSplit[1];				
				String monthEnmt = CommonUtil.getLastDay(Integer.parseInt(year), Integer.parseInt(month));
				commonMap.put("monthEnmt", monthEnmt);
		    	list = commonService.selectList("sch_rf_rentfclts.rentFcltsList", commonMap.getMap());	
		 
    		
    		List holiList = CommonHoliday.isLegalHoliday();
    		Map addMap = new HashMap<>();
			for ( int hi = 0 ; hi < holiList.size() ; hi ++){				
				addMap = (HashMap) holiList.get(hi);
				addMap.put( "rentTitle", addMap.get("schdulTitle"));
				addMap.put( "endde", addMap.get("bgnde"));		
				addMap.put( "alldayAt", "Y");		
				addMap.put( "color", "#f30");
				list.add(addMap);
				addMap = new HashMap();
			}
			
			//대체휴일 리스트 호출
			List alterList = CommonHoliday.isAlternative();

			for ( int al = 0 ; al < alterList.size() ; al ++){
				
				addMap = (HashMap) alterList.get(al);
				addMap.put( "rentTitle", addMap.get("schdulTitle"));
				addMap.put( "endde", addMap.get("bgnde"));
				addMap.put( "alldayAt", "Y");
				addMap.put( "color", "#f30");		
				list.add(addMap);
				addMap = new HashMap();
			}		
		    }
    		
    	} catch (IOException e) {
    		log.debug(" RfRentFcltsController[ajaxRentFcltsList] IOException : " + e.getMessage());
    	} catch (SQLException e) {
    		log.debug(" RfRentFcltsController[ajaxRentFcltsList] SQLException : " + e.getMessage());
    	}
    	json = gson.toJson(list);
    	PrintWriter out = null;
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		log.debug(" RfRentFcltsController[ajaxRentFcltsList] IOException : " + e.getMessage());
    	} finally {
    		out.flush();
    		out.close();
    	}
    	return;
    }  
    
    public void ajaxRentFcltsCnt(@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);// 사용자 정보	
    	if(userInfo == null) {
    		CommonUtil.alertException(response, "로그인이 필요합니다.");
    		return;
    	}
    	
    	commonMap.put("regId", ""+userInfo.get("mberId"));
    	
    	Gson gson = new Gson();
    	String json = "";
    	
    	int rentFcltsCnt = 0;
    	try {
    		rentFcltsCnt = (int) commonService.selectObject("sch_rf_rentfclts.selectRentFcltsCnt", commonMap.getMap());
		} catch (IOException e) {
			log.debug(" RfRentFcltsController[ajaxRentFcltsCnt] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" RfRentFcltsController[ajaxRentFcltsCnt] SQLException : " + e.getMessage());
		}	
    	json = gson.toJson(rentFcltsCnt);
    	PrintWriter out = null;
    	try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		log.debug(" RfRentFcltsController[ajaxRentFcltsCnt] IOException : " + e.getMessage());
    	} finally {
    		out.flush();
    		out.close();
    	}
    	return;
    }  
    
    public void ajaxRentFcltsDateList(HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
    	
    	//String json = "";
    	
    	List list = null;
    	try {
    		List schdulList = commonService.selectList("sch_rf_rentfclts.selectSchdulList", commonMap.getMap());
    		List holiList = CommonHoliday.isLegalHoliday();
    		
    		String holiCk = "N";
    		for(int i =0;i<holiList.size();i++){
    			Map ho = (Map) holiList.get(i);
    			String date = (String) ho.get("bgnde");
    			String schDate = (String) commonMap.get("sch_date");
    			if(date.indexOf(schDate) > -1){
    				holiCk = "Y";
    				break;
    			}
    		}
    		List alterList = CommonHoliday.isAlternative();
    		for(int i =0;i<alterList.size();i++){
    			Map ho = (Map) alterList.get(i);
    			String date = (String) ho.get("bgnde");
    			String schDate = (String) commonMap.get("sch_date");
    			if(date.indexOf(schDate) > -1){
    				holiCk = "Y";
    				break;
    			}
    		}
    		commonMap.put("holiCk",holiCk);
    		
    		
    		if (schdulList.size()>0){
    			commonMap.put("schdul" , "H");
    		}else{
    			list = commonService.selectList("sch_rf_rentfclts.selectRentFcltsDateList", commonMap.getMap());
    			commonMap.put("list",list);
    		}
    		
		} catch (IOException e) {
			log.debug(" RfRentFcltsController[ajaxSchduDateList] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" RfRentFcltsController[ajaxSchduDateList] SQLException : " + e.getMessage());
		}	
    	PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(commonMap.getMap());
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug("PmPopupController[selectPopInsttList] IOException : " + e.getMessage());
		} finally {
			if ( out != null ) {
				 out.flush();
				 out.close();
			}
		}
		return;
	}
    
    public String rentFcltsInsertPage(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {

    	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);// 사용자 정보	
    	if(userInfo == null)
    		return CommonUtil.alertException(response, "로그인이 필요합니다.");
   
		//홈페이지 운영자 권한
		if(CommonAuth.hasAuthOnlyCode(userInfo, "1") || CommonAuth.hasAuthOnlyCode(userInfo, "2") || CommonAuth.hasSuperAuth(userInfo)){
			request.setAttribute("homeAdminAuth","Y");
		}else{
			request.setAttribute("homeAdminAuth","N");
		}	
		
    	//List timeList = null;
		//String basicHldyAt = "";
    	try {    		
    		Map fcltsInfo = commonService.selectMap("sch_rf_rentfclts.selectFcltsInfo", commonmap.getMap());
	    	model.addAttribute("fcltsInfo", fcltsInfo);
		} catch (IOException e) {
			log.debug(" RfRentFcltsController[rentFcltsInsertPage] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" RfRentFcltsController[rentFcltsInsertPage] SQLException : " + e.getMessage());
		}	
    	
    	model.addAttribute("content", "nfu/sch/ad/rf/rentFcltsInsert.jsp");
    	
    	commonmap.put("sys_id", sysID);		
    	model.addAttribute("Map", commonmap.getMap());
    	return CommonUtil.getSubLayoutPathBySysID(request, sysID);
    }
    
    public void insertRentFcltsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap,  ModelMap model) {
    	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);// 사용자 정보	
    	if(userInfo == null) {
    		CommonUtil.alertException(response, "로그인이 필요합니다.");
    		return;
    	}
   
    	//등록자정보 설정
    	commonmap.put("regId", userInfo.get("mberId"));
    	commonmap.put("regNm", userInfo.get("mberNm"));  
    	commonmap.put("regIp", CommonUtil.getPublicIpByUser(request));	
    	

    	commonmap.put("confmAt", "N");
    	
    	int ret = 0;
    	//String basicHldyAt ="";
	 		
 		try {
 			int rentCount = (int) commonService.selectObject("sch_rf_rentfclts.selectRentList", commonmap.getMap());
 			if(rentCount <= 0){
 				String fcltRentSeq  = (String) commonService.selectObject("sch_rf_rentfclts.selectSeqRentFclts", commonmap.getMap());
 				commonmap.put("fclts_rent_seq",fcltRentSeq);
 				ret += commonService.insertQuery("sch_rf_rentfclts.insertRentFcltsInfo", commonmap.getMap());
				commonmap.put("histTy","I");
				commonmap.put("histUsid",userInfo.get("mberId"));
				commonmap.put("histUsnm",userInfo.get("mberNm"));
				commonmap.put("histUsip",CommonUtil.getPublicIpByUser(request));
				commonService.insertQuery("sch_rf_rentfclts.insertRentHist", commonmap.getMap());
 			}else{
 				ret = 2;
 			}
 			commonmap.put("ret", ret);
 		} catch (IOException e) {
 			log.debug(" RfRentFcltsController[insertRentFcltsInfo] IOException : " + e.getMessage());
 		} catch (SQLException e) {
 			log.debug(" RfRentFcltsController[insertRentFcltsInfo] SQLException : " + e.getMessage());
 		}
 		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(" RfRentFcltsController[insertRentFcltsInfo] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
 	} 
    
    public void updateRentInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap,  ModelMap model) {
    	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);// 사용자 정보	
    	//Map<String, Object> sysInfo = SystemSchSessionInfo.getSessionSysInfo(request, sysID);
    	if(userInfo == null) {
    		CommonUtil.alertException(response, "로그인이 필요합니다.");
    		return;
    	}
    	boolean isAuth = false;
    	
    	if (userInfo != null) {
			for(int idx = 0; idx < useCrawAuthor.length; idx++) {
				isAuth |= CommonAuth.hasAuth(userInfo, sysID, useCrawAuthor[idx]);
			}
    	}
    	int ret = 0;
 		try {
 			int rentCount = (int) commonService.selectObject("sch_rf_rentfclts.selectRentList", commonmap.getMap());
 			
 			
 			Map rentInfo = commonService.selectMap("sch_rf_rentfclts.selectRentFcltsInfo", commonmap.getMap());
 			
    		String mberId = Objects.toString(userInfo.get("mberId"),"");
    		String regId = Objects.toString(rentInfo.get("regId"),"");
    		
    		if((mberId.isEmpty() || regId.isEmpty() || !mberId.equals(regId)) && !isAuth) { // 관리자가 아니고, 타인의 정보 수정 시도
    			ret = -1;
    		}
    		else {
	 			//String reqstAuthorAuth = (String) rentInfo.get("reqstAuthor");
	 			
	 			List schdulList = commonService.selectList("sch_rf_rentfclts.selectSchdulList", commonmap.getMap());
	    		List holiList = CommonHoliday.isLegalHoliday();
	    		
	    		String holiCk = "N";
	    		for(int i =0;i<holiList.size();i++){
	    			Map ho = (Map) holiList.get(i);
	    			String date = (String) ho.get("bgnde");
	    			String schDate = (String) commonmap.get("bgnde");
	    			if(date.indexOf(schDate) > -1){
	    				holiCk = "Y";
	    				break;
	    			}
	    		}
	    		List alterList = CommonHoliday.isAlternative();
	    		for(int i =0;i<alterList.size();i++){
	    			Map ho = (Map) alterList.get(i);
	    			String date = (String) ho.get("bgnde");
	    			String schDate = (String) commonmap.get("bgnde");
	    			if(date.indexOf(schDate) > -1){
	    				holiCk = "Y";
	    				break;
	    			}
	    		}
	    		if(schdulList.size()>0){
	    			holiCk = "Y";
	    		}
	 			
	 			String confmAt = (String) rentInfo.get("confmAt");
	 			if(holiCk.equals("N")){
	 			if(confmAt.equals("N")){
		 			if(rentCount <= 0){
		 				ret += commonService.updateQuery("sch_rf_rentfclts.updateRentFcltsInfo", commonmap.getMap());
						commonmap.put("histTy","U");
						commonmap.put("histUsid",userInfo.get("mberId"));
						commonmap.put("histUsnm",userInfo.get("mberNm"));
						commonmap.put("histUsip",CommonUtil.getPublicIpByUser(request));
						commonService.insertQuery("sch_rf_rentfclts.insertRentHist", commonmap.getMap());
		 			}else{
		 				ret = 2;
		 			}
	 			}else{
	 				ret = 3;
	 			}
	 			}else{
	 				ret=4;
	 			}
    		}
 			commonmap.put("ret", ret);
 		} catch (IOException e) {
 			log.debug(" RfRentFcltsController[updateRentInfo] IOException : " + e.getMessage());
 		} catch (SQLException e) {
 			log.debug(" RfRentFcltsController[updateRentInfo] SQLException : " + e.getMessage());
 		}
 		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(" RfRentFcltsController[updateRentInfo] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
 	} 
    
    public void ajaxSelectRentTimeCheck(@PathVariable("ctx") String sysID, HttpServletRequest request,HttpServletResponse response) {
    	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);// 사용자 정보	
    	//로그인 여부
    	if(userInfo == null){
    		CommonUtil.alertException(response, "로그인이 필요합니다.");
    		return;
    	}
    	Gson gson = new Gson();
    	String json = "";
    	int timeCheck = 0;
    	String timeCheckYN = "";
    	//예약가능시간 체크
		try {
			timeCheck = (int) commonService.selectObject("sch_rf_rentfclts.selectRentTimeCheck", null);
			if(timeCheck > 0){
				timeCheckYN = "Y";
			}else{
				timeCheckYN = "N";
			}
		} catch (IOException | SQLException e1) {
			log.debug(this.getClass().getName() + "ajaxSelectRentTimeCheck " + e1.getClass().getName() + " : " + e1.getMessage());
		}
		json = gson.toJson(timeCheckYN);
		PrintWriter out = null;
		
		try {
    		response.setCharacterEncoding("utf-8");
    		out = response.getWriter();
    		out.print(json);
    	} catch (IOException e) {
    		log.debug(" RfRentFcltsController[ajaxSelectRentTimeCheck] IOException : " + e.getMessage());
    	} finally {
    		out.flush();
    		out.close();
    	}
    	return;
    }    
    
    public void ajaxSelectYearRentfcltsList(@PathVariable("ctx") String sysID,  HttpServletResponse response, CommonMap commonMap) {
		Gson gson = new Gson();
		
		String json = "";
		List list = null;
		
		commonMap.put("sys_id", sysID);
		
		try {
			list = commonService.selectList("sch_rf_rentfclts.selectYearRentfcltsList", commonMap.getMap());
			for(int i = 0 ; i < list.size() ; i ++){
				log.debug("list === "+list.get(i));
			}
		} catch (IOException e) {
			log.debug(" CommonController[ajaxSelectYearRentfcltsList] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" CommonController[ajaxSelectYearRentfcltsList] SQLException : " + e.getMessage());
		}
		
		json = gson.toJson(list);
		
		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			log.debug(" CommonController[ajaxSelectYearRentfcltsList - out.print(json)] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
		
	}
    
    public String rentFcltsUpdate(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);// 사용자 정보
    	
    	if(userInfo == null) {
    		return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
    	}
    	
    	boolean isAuth = false;
    	
    	if (userInfo != null) {
			for(int idx = 0; idx < useCrawAuthor.length; idx++) {
				isAuth |= CommonAuth.hasAuth(userInfo, sysID, useCrawAuthor[idx]);
			}
    	}
    	model.addAttribute("isAuth", isAuth);
    	try {    		
    		Map rentInfo = commonService.selectMap("sch_rf_rentfclts.selectRentFcltsInfo", commonmap.getMap());
    		String mberId = AddonUtil.nvlEmpty(""+userInfo.get("mberId"));
    		String regId = AddonUtil.nvlEmpty(""+rentInfo.get("regId"));
    		if((mberId.isEmpty() || regId.isEmpty() || !mberId.equals(regId)) && !isAuth) { // 관리자가 아니고, 타인의 정보 수정 시도
    			return CommonUtil.alertException(response, "잘못된 접속 정보입니다.");
    		}
    		else {
    			model.addAttribute("rentInfo", rentInfo);
    		}
		} catch (IOException e) {
			log.debug(" RfRentFcltsController[rentFcltsInsertPage] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" RfRentFcltsController[rentFcltsInsertPage] SQLException : " + e.getMessage());
		}	
    	
    	commonmap.put("sys_id", sysID);		
    	model.addAttribute("Map", commonmap.getMap());
    	return "forward:/WEB-INF/jsp/nfu/sch/ad/rf/rentFcltsUpdate.jsp";
    }
    
    public String rentFcltsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonmap, ModelMap model)  {
    	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);// 사용자 정보
    	
    	if(userInfo == null) {
    		return CommonUtil.alertException(response, "로그인 후 이용바랍니다.");
    	}
    	
    	boolean isAuth = false;
    	
    	if (userInfo != null) {
			for(int idx = 0; idx < useCrawAuthor.length; idx++) {
				isAuth |= CommonAuth.hasAuth(userInfo, sysID, useCrawAuthor[idx]);
			}
    	}
    	model.addAttribute("isAuth", isAuth);
    	try {    		
    		Map rentInfo = commonService.selectMap("sch_rf_rentfclts.selectRentFcltsInfo", commonmap.getMap());
    		String mberId = AddonUtil.nvlEmpty(""+userInfo.get("mberId"));
    		String regId = AddonUtil.nvlEmpty(""+rentInfo.get("regId"));
    		if((mberId.isEmpty() || regId.isEmpty() || !mberId.equals(regId)) && !isAuth) { // 관리자가 아니고, 타인의 정보 조회 시도
     			return CommonUtil.alertException(response, "잘못된 접속 정보입니다.\n(※ 본인글만 열람이 가능합니다)");
    		}
    		else {
    			model.addAttribute("rentInfo", rentInfo);
    		}
		} catch (IOException e) {
			log.debug(" RfRentFcltsController[rentFcltsInsertPage] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" RfRentFcltsController[rentFcltsInsertPage] SQLException : " + e.getMessage());
		}	
    	
    	commonmap.put("sys_id", sysID);		
    	model.addAttribute("Map", commonmap.getMap());
    	return "forward:/WEB-INF/jsp/nfu/sch/ad/rf/rentFcltsInfo.jsp";
    }
    
    public void updateRentConfm(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap,  ModelMap model) {
		int ret = 0;
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);// 사용자 정보
		boolean isAuth = false;
		try {
			
			if(userInfo != null){
				
					for(int idx = 0; idx < useCrawAuthor.length; idx++) {
						isAuth |= CommonAuth.hasAuth(userInfo, sysID, useCrawAuthor[idx]);
					}
			}
			if(userInfo != null && isAuth){
				//승인정보 수정
				ret += commonService.updateQuery("sch_rf_rentfclts.updateRentConfm", commonmap.getMap());
				//이력등록
				
				commonmap.put("histTy",commonmap.get("confmAt"));
				commonmap.put("histUsid",userInfo.get("mberId"));
				commonmap.put("histUsnm",userInfo.get("mberNm"));
				commonmap.put("histUsip",CommonUtil.getPublicIpByUser(request));
				commonService.insertQuery("sch_rf_rentfclts.insertRentHist", commonmap.getMap());
			}else{
				CommonUtil.alertException(response, "권한이 없습니다.");
				return;
			}
			
				
		} catch (IOException e) {
			log.debug(" RfRentFcltsManageController[insertFcltsSchedulInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" RfRentFcltsManageController[insertFcltsSchedulInfo] SQLException : " + e.getMessage());
		}	
		
		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(" RfRentFcltsManageController[insertFcltsSchedulInfo] IOException : "+e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	} 
    
    public void deleteRentFcltsInfo(@PathVariable("ctx") String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonmap,  ModelMap model) {
    	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);// 사용자 정보
    	boolean isAuth = false;
    	if(userInfo == null) {
    		CommonUtil.alertException(response, "로그인이 필요합니다.");
    		return;
    	}
    	else {
			for(int idx = 0; idx < useCrawAuthor.length; idx++) {
				isAuth |= CommonAuth.hasAuth(userInfo, sysID, useCrawAuthor[idx]);
			}
    	}
    	int ret = 0;
	 		
 		try {
 			Map rentInfo = commonService.selectMap("sch_rf_rentfclts.selectRentFcltsInfo", commonmap.getMap());
 			if(rentInfo!=null){
 	    		String mberId = Objects.toString(userInfo.get("mberId"),"");
 	    		String regId = Objects.toString(rentInfo.get("regId"),"");
 	    		if((mberId.isEmpty() || regId.isEmpty() || !mberId.equals(regId)) && !isAuth) { // 관리자가 아니고, 타인의 정보 삭제 시도
 	    			ret = -1;
 	    		}
 	    		else {
 		 			ret += commonService.updateQuery("sch_rf_rentfclts.deleteRentFcltsInfo", commonmap.getMap());
 		 			
 		 			commonmap.put("histTy","D");
 					commonmap.put("histUsid",userInfo.get("mberId"));
 					commonmap.put("histUsnm",userInfo.get("mberNm"));
 					commonmap.put("histUsip",CommonUtil.getPublicIpByUser(request));
 					commonService.insertQuery("sch_rf_rentfclts.insertRentHist", commonmap.getMap());
 	    		}
 			}
 			commonmap.put("ret", ret);
 		} catch (IOException e) {
 			log.debug(" RfRentFcltsController[insertRentFcltsInfo] IOException : " + e.getMessage());
 		} catch (SQLException e) {
 			log.debug(" RfRentFcltsController[insertRentFcltsInfo] SQLException : " + e.getMessage());
 		}
 		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(ret);
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(" RfRentFcltsController[insertRentFcltsInfo] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
 	} 
}
