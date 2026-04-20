package egovframework.nfu.co.sv.service;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.net.HttpURLConnection;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLEncoder;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.NoSuchAlgorithmException;
import java.security.PrivateKey;
import java.sql.SQLException;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Base64;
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
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.DataFormatter;
import org.apache.poi.ss.usermodel.DateUtil;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFDataFormat;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.ui.ModelMap;
import org.springframework.util.FileCopyUtils;
import org.springframework.web.multipart.MultipartRequest;

import com.google.gson.Gson;
import com.ibm.icu.text.SimpleDateFormat;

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

@Service("svSchedulViewSchService")
public class SvSchedulViewSchServiceImpl implements SvSchedulViewSchService{

	Logger log = Logger.getLogger(this.getClass());

	@Resource(name = "commonService")
	private CommonService commonService;
	
	@Resource(name = "commonFileService")
	CommonFileService commonFileService;
	
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;

	@Autowired
	private CommonMenuAccess commonMenuAccess;

	private static String accessMenuTy = "SCHDUL";

	/* 크롤링 기능 사용권한
	 *  - 추가해야 될 권한이 있는 경우, 아래 전역변수에 삽입하여야 한다.
	 * AUTHOR_CODE,			AUTHOR_NM
	 * 0					총관리자
	 * 1					홈페이지 관리자
	 * 2					홈페이지 운영자
	 * 11					온라인신청 관리자
	 * 13					일정 관리자
	 */
	private static final String[] useCrawAuthor = new String[]{"0", "1", "2", "11", "13"};

	public static final int KEY_SIZE = 2048;
	/**
	 * 일정달력보기 
	 * (사용자들 홈페이지에 출력)
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	public String schdulCalendarView(String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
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

			// 월초 설정
			if(commonMap.get("monthFirst") == null && commonMap.get("bgnde") == null){
				model.addAttribute("monthFirst", CommonUtil.getMonthFirst());
			}else if(commonMap.get("bgnde") != null && commonMap.get("monthFirst") == null) {
				String bgnde = (String) commonMap.get("bgnde");
				String [] bgndeSplit = bgnde.split("/");
				String year = bgndeSplit[0];
				String month = bgndeSplit[1];				
				String monthFirst = CommonUtil.getFristDay(Integer.parseInt(year), Integer.parseInt(month));
				model.addAttribute("monthFirst", monthFirst);
				
			} else {
				model.addAttribute("monthFirst", commonMap.get("monthFirst"));
			}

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

			// 월말 설정

			if(commonMap.get("monthFirst") == null  && commonMap.get("endde") == null){//평상시, 메뉴를 통한 접근
				model.addAttribute("monthEnmt", CommonUtil.getMonthEnmt());
			} else if(commonMap.get("endde") != null && commonMap.get("monthFirst") == null) {//날짜 입력 했을때
				String bgnde = (String) commonMap.get("bgnde");
				String [] bgndeSplit = bgnde.split("/");
				String year = bgndeSplit[0];
				String month = bgndeSplit[1];				
				String monthEnmt = CommonUtil.getLastDay(Integer.parseInt(year), Integer.parseInt(month));
				model.addAttribute("monthEnmt", monthEnmt);
			} else {//나이스연계
				model.addAttribute("monthEnmt", commonMap.get("monthEnmt"));
			}
			model.addAttribute("isAuth",isAuth);
			model.addAttribute("content", "nfu/sch/co/sv/schdulCalendarView.jsp");
			model.addAttribute("scMap", commonMap.getMap());
		}
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}

	/**
	 * 일정 리스트 불러오기(달력)
	 * (사용자들 홈페이지에 출력)
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */

	public void selectSvList(String sysID,HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {

		List schdulAllList = new ArrayList();
		boolean isAuth = false;
		int holidaySeq = 0;
		try {

			//일정 데이터 호출
			List scList = commonService.selectList("sch_sc_schdul.selectSchduList", commonMap.getMap());

			if ( scList != null ) {

				//일정 제목 태그 체크
				for ( int sc = 0 ; sc < scList.size() ; sc++ ){
					Map schdul = (Map) scList.get(sc);
					if ( schdul.get("schdulTitle") != null ) {
						schdul.put("schdulTitle", WebFilterUtil.getSecReverseTxt(schdul.get("schdulTitle").toString()) );
					}
					schdulAllList.add(schdul);
				}
			}		

			//공휴일 리스트 호출
			Map addMap = new HashMap();

			List holiList = CommonHoliday.isLegalHoliday();
			for ( int hi = 0 ; hi < holiList.size() ; hi ++){				
				addMap = (HashMap) holiList.get(hi);
//			    addMap.put( "schdulSeq", "holiday");
				addMap.put( "schdulSeq", ("holiday" + holidaySeq));
				addMap.put( "schdulTitle", addMap.get("schdulTitle"));
				addMap.put( "endde", addMap.get("bgnde"));		
				addMap.put( "alldayAt", "Y");		
				addMap.put( "color", "#F78181");
				schdulAllList.add(addMap);
				addMap = new HashMap();
				holidaySeq++;
			}
			
			//대체휴일 리스트 호출
			List alterList = CommonHoliday.isAlternative();

			for ( int al = 0 ; al < alterList.size() ; al ++){
				
				addMap = (HashMap) alterList.get(al);
				addMap.put( "schdulSeq", ("holiday" + holidaySeq));
//				addMap.put( "holidaySeq", "holiday");
				addMap.put( "schdulTitle", addMap.get("schdulTitle"));
				addMap.put( "endde", addMap.get("bgnde"));
				addMap.put( "alldayAt", "Y");
				addMap.put( "color", "#F78181");		
				schdulAllList.add(addMap);
				addMap = new HashMap();
				holidaySeq++;
			}			

			//추가 대체 휴일 리스트 호출
			List addHldyList = commonService.selectList("sch_sc_schdul.selectAddHldyist", commonMap.getMap()); 
			if ( addHldyList != null){

				for ( int hl = 0 ; hl < addHldyList.size() ; hl++ ){
					addMap = (Map) addHldyList.get(hl);
					addMap.put("schdulSeq",  ("holiday" + holidaySeq));
//					addMap.put( "schdulSeq", "holiday");
					addMap.put("schdulTitle", addMap.get("hldyTitle"));
					addMap.put("bgnde", addMap.get("hldyDate"));
					addMap.put("endde", addMap.get("hldyDate"));
					addMap.put("alldayAt", "Y");
					addMap.put("color", "#F78181");
					schdulAllList.add(addMap);
					addMap = new HashMap();
					holidaySeq++;
				}
			}			

			// 사용자 정보 호출
			Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			Map resultAt = new HashMap();

			// 사용가능한 권한 체크
			Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			if(SSuserInfo !=null){

				if (loginInfo != null) {
					for(int idx = 0; idx < useCrawAuthor.length; idx++) {
						isAuth |= CommonAuth.hasAuth(loginInfo, sysID, useCrawAuthor[idx]);
					}
					if(isAuth){
						resultAt.put("resultAt", "Y");
					}
				}else{
					resultAt.put("resultAt", "N");
				}
			}else{
				resultAt.put("resultAt", "N");
			}
			schdulAllList.add(0,resultAt);

		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectSvList");
		}

		Gson gson = new Gson();
		String json = "";
		json = gson.toJson(schdulAllList);
		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "selectSvList");
		} finally {
			if ( out != null ) {
				out.flush();
				out.close();
			}
		}
		return;
	}

	/**
	 * 일정 리스트 호출 ( 위젯 )
	 * (사용자들 홈페이지에 출력)
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */

	public void selectWidgSvList(String sysID,HttpServletRequest request,HttpServletResponse response, CommonMap commonMap) {
		long startTime = System.nanoTime();
		String srchDate= null;
		int cnt = 0;//정렬
		try {

			//일정 데이터 호출
			List scList = commonService.selectList("sch_sc_schdul.selectSchduList", commonMap.getMap());
			if ( scList != null ) {
				//일정 제목 태그 체크
				for ( int sc = 0 ; sc < scList.size() ; sc++ ){
					Map schdul = (Map) scList.get(sc);
					if ( schdul.get("schdulTitle") != null ) {
						schdul.put("schdulTitle", WebFilterUtil.getSecReverseTxt(schdul.get("schdulTitle").toString()) );
					}
				}
			}

			//일정 설정
			if ( commonMap.get("srchDate") != null ) {
				srchDate = (String)commonMap.get("srchDate");	

			}

			String yyyy = commonMap.get("srchDate") == null ? CommonUtil.getYear() : commonMap.get("srchDate").toString().substring(0, 4);
			// 일정전체목록
			ArrayList schdulAllList = new ArrayList();
			//공휴일 리스트 호출
			List holiList = CommonHoliday.isLegalHoliday(yyyy);//공휴일
			ArrayList holidayList = new ArrayList();
			Map addMap = new HashMap();
          	int i = 0; 
          	for ( int hi = 0 ; hi < holiList.size() ; hi ++){
          		  addMap = (HashMap) holiList.get(hi);
          		  String bgnde = (String)addMap.get("bgnde");
          		  if(bgnde != null && srchDate != null) {
	          		  if ( bgnde.indexOf(srchDate) != -1) {
	             		   addMap.put( "schdulSeq", "holiday");
		               	   addMap.put( "endde", addMap.get("bgnde"));		
		               	   holidayList.add(i,addMap);
	              		   i++;
	          		  }
          		  }
          		  addMap = new HashMap();
          	 }
			
          	//공휴일(대체휴일) 리스트 호출
          	List alterList = CommonHoliday.isAlternative(yyyy);
          	ArrayList alterdayList = new ArrayList();
          	int j= 0; 
          	for ( int al = 0 ; al < alterList.size() ; al ++){
          		  addMap = (HashMap) alterList.get(al);
          		  String bgnde = (String)addMap.get("bgnde");
          		  if(bgnde != null && srchDate != null) {
		          	  if ( bgnde.indexOf(srchDate) != -1) {
		          		   addMap.put( "schdulSeq", "holiday");
		             	   addMap.put( "endde", addMap.get("bgnde"));
		             	   alterdayList.add(j,addMap);
		             	   j++;
		          	  }
          		  }
          		  addMap = new HashMap();
          	}
			
		  //추가 대체 휴일 리스트 호출
         	List addHldyList = commonService.selectList("sch_sc_schdul.selectAddHldyist", commonMap.getMap());
         	ArrayList addHldydayList = new ArrayList();
         	if ( addHldyList != null){
         		for ( int hl = 0 ; hl < addHldyList.size() ; hl++ ){
         			 addMap = (Map) addHldyList.get(hl);
         			 String bgnde = (String)addMap.get("hldyDate");
             		 if(bgnde != null && srchDate != null) {
	   	          	  	 if ( bgnde.indexOf(srchDate) != -1) {
			       			  addMap.put("schdulSeq",  "holiday");
			       			  addMap.put("endde", addMap.get("hldyDate"));
			       			  addHldydayList.add(hl,addMap);
	   	          	  	 }
             		 }
         			 addMap = new HashMap();
         		}
         	}
         	
			schdulAllList = AddonUtil.sumArrayList2(schdulAllList, holidayList, srchDate,"bgnde","hldyDate");
			schdulAllList = AddonUtil.sumArrayList2(schdulAllList, alterdayList, srchDate,"bgnde","hldyDate");
			schdulAllList = AddonUtil.sumArrayList2(schdulAllList, addHldydayList, srchDate,"bgnde","hldyDate");	
			schdulAllList = AddonUtil.sumArrayList2(schdulAllList, scList, srchDate,"bgnde","hldyDate");
			schdulAllList = AddonUtil.reSortDateList(schdulAllList,"bgnde","hldyDate");
			
			long endTime = System.nanoTime() - startTime;
			commonMap.put("list", schdulAllList);
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "selectWidgSvList");
		}

		Gson gson = new Gson();
		String json = "";
		json = gson.toJson(commonMap.getMap());
		PrintWriter out = null;
		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "selectWidgSvList");
		} finally {
			if ( out != null ) {
				out.flush();
				out.close();
			}
		}
		return;
	}
	
	/**
	 * 일정상세보기
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	public String schdulDetailView(String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
		String monthFirst = null;
		String monthEnmt = null;		
		// 메뉴 접근권한 체크
		if (!commonMenuAccess.menuAccessCheck(request, commonMap, sysID, accessMenuTy)) {
			return CommonUtil.alertException(response, request.getAttribute("menuAccessMsg") + "");

		} else {
			Map schdulInfo = null;

			try {//holiday 처리
				
				String seq = commonMap.get("schdulSeq").toString().replace("holiday", "");
				if(commonMap.get("schdulSeq").toString().contains("holiday")){
					
					List holiList = CommonHoliday.isLegalHoliday();
					holiList.addAll(CommonHoliday.isAlternative());
					holiList.addAll(commonService.selectList("sch_sc_schdul.selectAddHldyist", commonMap.getMap()));
					schdulInfo = (Map) holiList.get(Integer.parseInt(seq));
					
					
					schdulInfo.put("endde", schdulInfo.get("bgnde"));
					schdulInfo.put("bgndeTime", "00:00:00");
					schdulInfo.put("enddeTime", "00:00:00");
					schdulInfo.put("schdulCn", schdulInfo.get("schdulTitle"));
					schdulInfo.put("sysId", commonMap.get("sysId"));
					schdulInfo.put("schdulSeq", commonMap.get("schdulSeq"));
					schdulInfo.put("alldayAt", "Y");
					schdulInfo.put("color", "#F78181");
					
					
				}
				else{
					
					//일정 상세조회
					schdulInfo = commonService.selectMap("sch_sc_schdul.selectSchdulInfo", commonMap.getMap());
				}
					
					model.addAttribute("mi", request.getAttribute("currMenuId"));
					
					if ( schdulInfo != null ) {
						
						//일정 내용 체크
						if ( schdulInfo.get("schdulCn") != null ) {
							schdulInfo.put("schdulCn", CommonUtil.getTextareaPrint(schdulInfo.get("schdulCn").toString()) );
						}
						
					}
					
					// 사용가능한 권한 체크
					Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
					boolean isAuth = false;
					
					if (loginInfo != null) {
						for(int idx = 0; idx < useCrawAuthor.length; idx++) {
							isAuth |= CommonAuth.hasAuth(loginInfo, sysID, useCrawAuthor[idx]);
						}
					}
					
					model.addAttribute("isAuth",isAuth);
					model.addAttribute("schdulInfo", schdulInfo);     
					//	    		monthFirst = CommonUtil.getFristDay(Integer.parseInt(commonMap.get("endde").toString().substring(0, 4)), Integer.parseInt(commonMap.get("endde").toString().substring(6, 7)));
					//	    		monthEnmt = CommonUtil.getLastDay(Integer.parseInt(commonMap.get("endde").toString().substring(0, 4)), Integer.parseInt(commonMap.get("endde").toString().substring(6, 7)));
					model.addAttribute("monthFirst",commonMap.get("momthFrist"));
					model.addAttribute("monthEnmt",commonMap.get("momthEnmt"));
					

			} catch (SQLException | IOException e) {
				CommonLog.debug(e, this.getClass(), "selectPopupList");
			}
			model.addAttribute("content", "nfu/sch/co/sv/schdulDetailView.jsp");
			model.addAttribute("scMap", commonMap.getMap());
		}
		return  CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}


	/**
	 * 일정입력페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	public String schdulInsertPage(String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {
		try {
			// 자동 등록 방지 시작
			HttpSession session = request.getSession();
	
			KeyPairGenerator generator = KeyPairGenerator.getInstance("RSA");
			generator.initialize(KEY_SIZE);
	
			KeyPair keyPair = generator.genKeyPair();
			PrivateKey privateKey = keyPair.getPrivate();
			
			// 세션에 공개키의 문자열을 키로하여 개인키를 저장한다.
			String privateKeyBase64 = Base64.getEncoder().encodeToString(privateKey.getEncoded());
			session.setAttribute("_schdulRsaPrivateKey_", privateKeyBase64);
			
			Object saved = session.getAttribute("_schdulRsaPrivateKey_");
	        // 자동 등록 방지 종료
			
			// 사용가능한 권한 체크
			Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			boolean isAuth = false;
	
			if (loginInfo != null) {
				for(int idx = 0; idx < useCrawAuthor.length; idx++) {
					isAuth |= CommonAuth.hasAuth(loginInfo, sysID, useCrawAuthor[idx]);
				}
			}
			if(isAuth){
				//오늘날짜
				commonMap.put("today", CommonUtil.getDate());
				commonMap.put("sysId", sysID);
				//월말날짜 
				commonMap.put("endDt", CommonUtil.getMonthEnmt());
	
				model.addAttribute("content", "nfu/sch/co/sv/schdulInsert.jsp");
				model.addAttribute("scMap", commonMap.getMap());
			}else{
				return CommonUtil.alertException(response, "접근 권한이 없습니다.");
			}
			
		} catch (NullPointerException e) {
		    CommonLog.debug(e, this.getClass(), "schdulInsertPage");
		} catch (NoSuchAlgorithmException e) {
		    CommonLog.debug(e, this.getClass(), "schdulInsertPage");
		}
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}


	/**
	 * 등록하기
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @throws ParseException 
	 * @
	 */
	public void insertSchdulInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,  ModelMap model) throws ParseException {

		try {

			// 사용자 정보 호출
			Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);


			// 시스템 아이디 설정
			String sysId = "";
			if (commonMap.get("sysId") != null) {
				sysId = (String) commonMap.get("sysId");

			} else {
				//ajax 결과값 설정
				commonMap.put("resultAt", "N");
			}
			// 사용가능한 권한 체크
			Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			boolean isAuth = false;

			if (loginInfo != null) {
				for(int idx = 0; idx < useCrawAuthor.length; idx++) {
					isAuth |= CommonAuth.hasAuth(loginInfo, sysID, useCrawAuthor[idx]);
				}
			}
			if(isAuth){
				int schdulCnt = Integer.parseInt(commonMap.get("schdulCnt").toString());
				if (schdulCnt > 0) {
					for (int i = 0; i < schdulCnt; i++) {
						String bgndeTime = (String) commonMap.get("bgndeTime/" + i)+":"+commonMap.get("bgndeMin/" + i)+":00";
						String enddeTime = (String) commonMap.get("enddeTime/" + i)+":"+commonMap.get("enddeMin/" + i)+":00";
						if ( bgndeTime.equals("00:00:00") && enddeTime.equals("00:00:00") ) {
							commonMap.put("allday","Y");
						}else{
							commonMap.put("allday","N");
						}
						//상세정보 입력
						commonMap.put("schdulTitle", commonMap.get("schdulTitle/" + i));
						commonMap.put("schdulCn", commonMap.get("schdulCn/" + i));
						commonMap.put("bgnde", commonMap.get("bgnde/" + i));
						commonMap.put("endde", commonMap.get("endDt/" + i));
						commonMap.put("bgndeTime", bgndeTime);
						commonMap.put("enddeTime", enddeTime);
						commonMap.put("color", commonMap.get("col/" + i));
						String day = AddonUtil.nvlEmpty((String) commonMap.get("sumDay/" + i));
						if(day.equals("allDay")){
							//일정등록하기
							commonService.insertQuery("sch_sc_schdul.insertSchdulInfo", commonMap.getMap());		
						}else{
							 String inputStartDate = (String) commonMap.get("bgnde");
							 String inputEndDate = (String) commonMap.get("endde");
						     SimpleDateFormat sdf = new SimpleDateFormat("yyyy/MM/dd");
						     Date startDate = sdf.parse(inputStartDate);
						     Date endDate = sdf.parse(inputEndDate);
						     ArrayList<String> dates = new ArrayList<String>();
						     Date currentDate = startDate;
					         while (currentDate.compareTo(endDate) <= 0) {
					            dates.add(sdf.format(currentDate));
					            Calendar c = Calendar.getInstance();
					            c.setTime(currentDate);
					            c.add(Calendar.DAY_OF_MONTH, 1);
					            currentDate = c.getTime();
					         }
						        if(dates.size() != 0){
						        	for(int j=0; j<dates.size(); j++){
						        		String date = dates.get(j);
						        		String weekDay = AddonUtil.getDayOfTheWeek(date);
						        		if(day.indexOf(weekDay) > -1){
						        			commonMap.put("bgnde", date);
											commonMap.put("endde", date);
						        			commonService.insertQuery("sch_sc_schdul.insertSchdulInfo", commonMap.getMap());		
					        		}
					        	}
					        }
						}
					
					}
				}

				//ajax 결과값 설정
				commonMap.put("resultAt", "Y");
			}else{
				commonMap.put("resultAt", "N");
			}

		} catch (IOException e) {
			log.debug(" SvSchedulViewController[insertSchdulInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" SvSchedulViewController[insertSchdulInfo] SQLException : " + e.getMessage());
		}	

		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(commonMap.getMap());
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(" SvSchedulViewController[insertSchdulInfo] IOException : "+e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	} 


	/**
	 * 일정수정 페이지
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	public String schdulUpdatePage(String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model)  {


		// 사용가능한 권한 체크
		Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
		boolean isAuth = false;

		if (loginInfo != null) {
			for(int idx = 0; idx < useCrawAuthor.length; idx++) {
				isAuth |= CommonAuth.hasAuth(loginInfo, sysID, useCrawAuthor[idx]);
			}
		}
		if(isAuth){
			try{

				//일정 상세 조회
				Map schdulInfo = commonService.selectMap("sch_sc_schdul.selectSchdulInfo", commonMap.getMap());

				if ( schdulInfo != null ) {
					String schdulCn = "";
					//일정내용 체크
					if ( schdulInfo.get("schdulCn") != null ) {
						schdulCn = WebFilterUtil.getSecReverseTxt(schdulInfo.get("schdulCn").toString());
						schdulCn = schdulCn.replaceAll("<br />", "\n");
						schdulInfo.put("schdulCn",schdulCn);
					}

				}
				model.addAttribute("schdulInfo", schdulInfo);

				model.addAttribute("content", "nfu/sch/co/sv/schdulModifyView.jsp");
				model.addAttribute("scMap", commonMap.getMap());
			}catch (IOException e) {
				log.debug(" SvSchedulViewController[schdulUpdatePage] IOException : " + e.getMessage());
			} catch (SQLException e) {
				log.debug(" SvSchedulViewController[schdulUpdatePage] SQLException : " + e.getMessage());
			}	
		}else{
			return CommonUtil.alertException(response, "접근 권한이 없습니다.");
		}
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
	}




	/**
	 * 수정하기
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	public void updateSchdulInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {

		try {

			// 사용자 정보 호출
			Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			// 시스템 아이디 설정
			String sysId = "";
			if (commonMap.get("sysId") != null) {
				sysId = (String) commonMap.get("sysId");

			} else {
				// ajax 결과값 설정
				commonMap.put("resultAt", "N");
			}


			// 사용가능한 권한 체크
			Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			boolean isAuth = false;

			if (loginInfo != null) {
				for(int idx = 0; idx < useCrawAuthor.length; idx++) {
					isAuth |= CommonAuth.hasAuth(loginInfo, sysID, useCrawAuthor[idx]);
				}
			}
			if(isAuth){
				// 일정 수정
				commonService.updateQuery("sch_sc_schdul.updateSchdulInfo", commonMap.getMap());
				// ajax 결과값 설정
				commonMap.put("resultAt", "Y");
			}else{
				// ajax 결과값 설정
				commonMap.put("resultAt", "N");
			}

		} catch (IOException e) {
			log.debug(" SvSchedulViewController[updateSchdulInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {

			log.debug(" SvSchedulViewController[updateSchdulInfo] SQLException : " + e.getMessage());
		}

		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(commonMap.getMap());
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(" SvSchedulViewController[updateSchdulInfo] IOException : " + e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	} 

	/**
	 * 삭제하기
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	public void deleteSchdulInfo(String sysID, HttpServletRequest request, HttpServletResponse response, CommonMap commonMap,  ModelMap model) {

		try {

			// 사용자 정보 호출
			Map SSuserInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			// 시스템 아이디 설정
			String sysId = "";
			if (commonMap.get("sysId") != null) {
				sysId = (String) commonMap.get("sysId");

			} else {
				// ajax 결과값 설정
				commonMap.put("resultAt", "N");
			}

			// 사용가능한 권한 체크
			Map<String, Object> loginInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
			boolean isAuth = false;

			if (loginInfo != null) {
				for(int idx = 0; idx < useCrawAuthor.length; idx++) {
					isAuth |= CommonAuth.hasAuth(loginInfo, sysID, useCrawAuthor[idx]);
				}
			}

			// 권한체크
			if(isAuth){
				//일정삭제
				commonService.deleteQuery("sch_sc_schdul.deleteSchdulInfo", commonMap.getMap());
				//ajax 결과값 설정
				commonMap.put("resultAt", "Y");
			}else{
				// ajax 결과값 설정
				commonMap.put("resultAt", "N");
			}

		} catch (IOException e) {
			log.debug(" SvSchedulViewController[deleteSchdulInfo] IOException : " + e.getMessage());
		} catch (SQLException e) {
			log.debug(" SvSchedulViewController[deleteSchdulInfo] SQLException : " + e.getMessage());
		}	

		PrintWriter out = null;

		try {
			response.setCharacterEncoding("utf-8");
			Gson gson = new Gson();
			String result = gson.toJson(commonMap.getMap());
			out = response.getWriter();
			out.print(result);
		} catch (IOException e) {
			log.debug(" SvSchedulViewController[deleteSchdulInfo] IOException : "+e.getMessage());
		} finally {
			out.flush();
			out.close();
		}
		return;
	} 


	/**
	 * 일정 크롤링 기능
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	public void schdulCrawling(String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model) throws Exception {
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

			String year = (String) commonMap.get("year");
			String month = (String) commonMap.get("month");
			{
				month = month.length() == 1 ? "0" + month : month;
				commonMap.put("month", month);
			}


			// 해당 월 삭제
			String strYear = year+"/"+month;
			count = commonService.deleteQuery("sch_sc_schdul.deleteSchdulCrawling", commonMap.getMap());

			// 대상 학교정보 조회
			Map<String, Object> sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", commonMap.getMap());

			// 2018.02.22 수정
			// ex) 2018년 1,2월 --> 나이스 월간일정에서 다음년도로 들어가지지 않고, 이전연도의 1,2월에 일정이 등록되어 있어 1,2월일 경우에는 받아온 년도에 -1를 해서 크롤링한다. 
			int crawlingYear = Integer.parseInt(year);
			if(Integer.parseInt(month) < 3) crawlingYear = crawlingYear - 1;

			String getUrl = "https://par.cne.go.kr/spr_sci_sf01_001.do?schulCode="+sysInfo.get("schdulInsttCode")+"&schulCrseScCode="+sysInfo.get("schdulInsttSeCode")+"&schulKndScCode=0"+sysInfo.get("schdulInsttSeCode")+"&ay="+crawlingYear+"&mm="+month;
			URL       		url   	= new URL(getUrl);
			URLConnection  	uCon  	= url.openConnection();
			try (InputStreamReader isr = new InputStreamReader(uCon.getInputStream(), "UTF-8");
				     BufferedReader br = new BufferedReader(isr)) {
				String     	line	= null;
				boolean 	start = false;
				boolean		bIsDescs = true; // <span></span>이 들어있는 line을 만나면 이후 </td>가 나올때까지 </span>이 들어있는 line을 찾는다
				String day = "";
				String buffer ="";
				while((line=br.readLine()) != null) {
					buffer += line.trim();
				}
				int startIndex = buffer.indexOf("<!-- 월간학사일정 조회 LIST START -->");
				int lastIndex = buffer.indexOf("<!-- 월간학사일정 조회 LIST END -->") ;
				buffer = buffer.substring(startIndex, lastIndex);
				String htmlString = "";
	
				int staertCheckIndex = 0;
				int lastCheckIndex = 0;
				String bufferResult = buffer;
	
				while(buffer != null) {
					staertCheckIndex = buffer.indexOf("<span");
					if(staertCheckIndex >-1){
						staertCheckIndex = staertCheckIndex+5;
					}else{
						break;
					}
					htmlString = buffer.substring(staertCheckIndex, buffer.length());
					buffer = buffer.substring(staertCheckIndex, buffer.length());
					lastCheckIndex = htmlString.indexOf(">");
					htmlString = htmlString.substring(0,lastCheckIndex);
					if(!htmlString.equals("")){
						buffer = buffer.replaceAll(htmlString,"");
						bufferResult = bufferResult.replaceAll(htmlString,"");
					}
				}
	
				if (bufferResult == null) bufferResult = "";
				bufferResult = bufferResult.replaceAll("<span></span>", "");
				bufferResult = bufferResult.replaceAll(" ","");
				while(bufferResult != null) {
					staertCheckIndex = bufferResult.indexOf("<span>");
					if(staertCheckIndex >-1){
						staertCheckIndex = staertCheckIndex+6;
					}else{
						break;
					}
					htmlString = bufferResult.substring(staertCheckIndex, bufferResult.length());
					bufferResult = bufferResult.substring(staertCheckIndex, bufferResult.length());
					lastCheckIndex = htmlString.indexOf("</span>");
					htmlString = htmlString.substring(0,lastCheckIndex);
					htmlString = htmlString.trim();
					if (AddonUtil.checkInputOnlyNumber(htmlString))   {
						day = htmlString;
					}
	
					if(!AddonUtil.checkInputOnlyNumber(htmlString) && !day.equals("")){
						Map<String, Object> insertMap = new HashMap<String, Object>();
						insertMap.put("sysId", sysID);
						insertMap.put("bgnde", year + "/" + month + "/" + day);
						insertMap.put("endde", year + "/" + month + "/" + day);
						insertMap.put("bgndeTime", "00:00:00");
						insertMap.put("enddeTime", "00:00:00");
						insertMap.put("allday", "Y");
						insertMap.put("schdulCn", htmlString);
						insertMap.put("schdulTitle", htmlString);
						insertMap.put("color", "");
						List holiList = CommonHoliday.isLegalHoliday();
						for ( int hi = 0 ; hi < holiList.size() ; hi ++){
							resultMap = (HashMap) holiList.get(hi);
							if(insertMap.get("bgnde").equals(resultMap.get("bgnde"))){
								insertMap.put("color", "#F78181");
							}
							if(insertMap.get("endde").equals(resultMap.get("bgnde"))){
								insertMap.put("color", "#F78181");
							}
						}
						//			       	CommonHoliday.isWeekend(Long.parseLong(insertMap.get("bgnde")+""));
						commonService.insertQuery("sch_sc_schdul.insertSchdulInfo", insertMap);
						count++;
					}
				}
				resultMap.clear();
			} catch (IOException e) {
				count = -1;
				log.error("행사일정 크롤링에 실패하였습니다", e.getCause());
			}

			/*			
			기존 크롤링

			while((line=br.readLine().trim()) != null) {	
				if(line.indexOf("<!-- 월간학사일정 조회 LIST START -->") > -1) start = true;
				if (line.indexOf("<!-- 월간학사일정 조회 LIST END -->") > -1) break;

				if (!start) {
					continue;
				}
				// 일자 획득
				if(line.indexOf("<span>") > -1 && line.indexOf("</span>") > -1) {
					bIsDescs = true;
					int iBegin = line.indexOf("<span>")+6;
					int iEnd = line.indexOf("</span>");
					if(iBegin > -1 && iEnd > -1) {
						day = line.substring(iBegin, iEnd);
					}
				}

				// 일자획득 2 일요일
				if(line.indexOf("<span  style=\"color:red\">") > -1 && line.indexOf("</span>") > -1) {
					bIsDescs = true;
					int iBegin = line.indexOf("<span  style=\"color:red\">")+25;
					int iEnd = line.indexOf("</span>");

					if(iBegin > -1 && iEnd > -1) {
						day = line.substring(iBegin, iEnd);
					}
					// 일자획득 이후 콘텐츠가 들어있는 line
				} else if(start && bIsDescs && line.indexOf("</span>") > -1) {
					int iBegin = line.indexOf(">")+1;
					int iEnd = line.indexOf("</span>");

					if(iBegin > -1 && iEnd > -1) {
						if (iBegin == iEnd) continue;

						descs = line.substring(iBegin, iEnd);
						//Object descs1 = Integer.parseInt(descs);
						descs_check = descs.replaceAll("0", "");

						if (!NumberUtils.isNumber(descs) && !AddonUtil.checkInputOnlyNumber(descs_check))   {
							Map<String, Object> insertMap = new HashMap<String, Object>();
							insertMap.put("sysId", sysID);
							insertMap.put("bgnde", year + "/" + month + "/" + day);
							insertMap.put("endde", year + "/" + month + "/" + day);
							insertMap.put("bgndeTime", "00:00:00");
							insertMap.put("enddeTime", "00:00:00");
							insertMap.put("allday", "Y");
							insertMap.put("schdulCn", descs);
							insertMap.put("schdulTitle", descs);

							commonService.insertQuery("sch_sc_schdul.insertSchdulInfo", insertMap);
						}
					}
				} 

				// </td>를 만나면 무조건 리셋
				else if(line.indexOf("</td>") > -1) {
					descs = "";
	                day = "";
	                bIsDescs = false;
				}
				count++;
			}*/
		} catch(IOException e) {
			count = -1;
			log.error("행사일정 크롤링에 실패하였습니다", e.getCause());
		} catch(Exception e) {
			count = -1;
			log.error("행사일정 크롤링에 실패하였습니다", e.getCause());
		} finally {
			//if(isr!=null){ try{ isr.close(); }catch(IOException e){}catch(Exception e){}finally{ isr=null; } }
			//if(br!=null){ try{ br.close(); }catch(IOException e){}catch(Exception e){}finally{ br=null; } }

			PrintWriter out = null;
			out = response.getWriter();
			response.setCharacterEncoding("utf-8");

			if(count > 0) {
				resultMap.put("result", "succ");
				System.out.println("행사일정 크롤링에 성공하였습니다.");
			} else if (count == 0){
				resultMap.put("result", "noData");
				System.out.println("데이터가 없습니다.");
			} else {
				resultMap.put("result", "fail");
			}

			Gson json = new Gson();
			out.print(json.toJson(resultMap));

			out.flush();
			out.close();
		}
	}


	/**
	 * 일정 크롤링 기능 20190122
	 *
	 * @param request
	 * @param response
	 * @param commonMap
	 * @param model
	 * @return
	 * @
	 */
	public void newSchdulCrawling(String sysID, HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model) throws Exception {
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

			String year = (String) commonMap.get("year");
			String month = (String) commonMap.get("month");
			{
				month = month.length() == 1 ? "0" + month : month;
				commonMap.put("month", month);
			}


			// 해당 월 삭제
			String strYear = year+"/"+month;
			count = commonService.deleteQuery("sch_sc_schdul.deleteSchdulCrawling", commonMap.getMap());

			// 대상 학교정보 조회
			Map<String, Object> sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", commonMap.getMap());
			String openapiCode = AddonUtil.nvlEmpty(sysInfo.get("schdulInsttCode")+"");

			// 일정 정보 START (open.neis.go.kr)
			StringBuilder urlBuilder = new StringBuilder("https://open.neis.go.kr/hub/SchoolSchedule"); // url

			String Type = "xml";
			String pIndex = "1";
			String pSize = "100";

			// 필수 파라메타
			urlBuilder.append("?"+URLEncoder.encode("Type","UTF-8")+"="+URLEncoder.encode(Type,"UTF-8")); // 호출문서(필수) : json, xml
			urlBuilder.append("&"+URLEncoder.encode("pIndex","UTF-8")+"="+URLEncoder.encode(pIndex,"UTF-8")); // 페이지위치(필수) : 기본값 1
			urlBuilder.append("&"+URLEncoder.encode("pSize","UTF-8") + "=" + URLEncoder.encode(pSize,"UTF-8")); // 페이지 당 신청 숫자(필수) : 기본값100
			urlBuilder.append("&"+URLEncoder.encode("ATPT_OFCDC_SC_CODE","UTF-8")+"="+URLEncoder.encode("R10","UTF-8")); // 시도교육청코드(필수) : 경남 : S10
			// urlBuilder.append("&"+URLEncoder.encode("SCHUL_CODE","UTF-8")+"="+URLEncoder.encode(sysInfo.getConnNeisCDSch(),"UTF-8")); // 학교코드(필수)
			urlBuilder.append("&"+URLEncoder.encode("SD_SCHUL_CODE","UTF-8")+"="+URLEncoder.encode(openapiCode,"UTF-8")); // 2018.10.25 변경된 표준학교코드 사용(필수)
			//            urlBuilder.append("&"+URLEncoder.encode("KEY","UTF-8")+"=3fc3f76c787944b293ae9dfb1807d5ea"); // KEY(필수) : 값을 입력하지 않을 경우 default로 테스트 정보만 넘어오게됨
			urlBuilder.append("&"+URLEncoder.encode("KEY","UTF-8")+"=b7e98ca8069c4adbaceb7fce20e510d8"); // KEY(필수) : 값을 입력하지 않을 경우 default로 테스트 정보만 넘어오게됨

			// 추가 파라메타(검색)
			urlBuilder.append("&"+URLEncoder.encode("AA_YMD","UTF-8")+"="+URLEncoder.encode(year+month,"UTF-8")); // 학사일정 일자

			String getUrl = "https://open.neis.go.kr/hub/SchoolSchedule?Type="+Type+"&pIndex="+pIndex+"&pSize="+pSize+"&ATPT_OFCDC_SC_CODE=S10&SD_SCHUL_CODE="+openapiCode+"&KEY=b7e98ca8069c4adbaceb7fce20e510d8&AA_YMD="+year+month;
//			System.out.println("getUrl"+getUrl);
			/*System.out.println("==== Schedule Data Start ====");
            System.out.println("URL -> " + urlBuilder.toString());*/

			//            URL 			   url = new URL(urlBuilder.toString());
			//            HttpURLConnection conn = (HttpURLConnection)url.openConnection();
			//            BufferedReader 		br = new BufferedReader(new InputStreamReader(conn.getInputStream()));

			URL 			url		= new URL(getUrl);
//	        URLConnection 	conn	= url.openConnection();
		
			// 외부 통신 proxy 사용
			String proxyServer = GlobalsConfigMap.getProxyServer();
			Proxy proxy = new Proxy(Proxy.Type.HTTP , new InetSocketAddress(proxyServer, 3128));
			HttpURLConnection con = (HttpURLConnection) url.openConnection(proxy);
			
			try (InputStreamReader isr = new InputStreamReader(con.getInputStream(), "UTF-8");
				     BufferedReader br = new BufferedReader(isr)) {
			
				String line;
				boolean check = false; // 정상처리여부
				String msg = ""; // result message
	
				int iBegin = 0;
				int iEnd = 0;
	
				// 기본정보 세팅
				Map<String, Object> insertMap = new HashMap<String, Object>();
				
				String spclschlCheck = AddonUtil.nvlEmpty(sysInfo.get("insttGrad")+"");
				String schoolCheck = "";
			    boolean schulSpclschlCheck = true;
			    int subIndex1 = 0;
			    int subIndex2 = 0;
			    if(!spclschlCheck.equals("spclschl")){
			       spclschlCheck = "";         
			    }
	
				while ((line = br.readLine()) != null) {
	
					if(check){
						// 데이터 가공 Start
			             if(!spclschlCheck.equals("")){
			                  if( line.indexOf("<SCHUL_CRSE_SC_NM>") > -1 ){
	//		                     <SCHUL_CRSE_SC_NM><![CDATA[고등학교]]></SCHUL_CRSE_SC_NM>
			                     subIndex1 = line.indexOf("<SCHUL_CRSE_SC_NM><![CDATA[")+27;
			                     subIndex2 = line.indexOf("]]></SCHUL_CRSE_SC_NM>");
			                     schoolCheck = line.substring(subIndex1, subIndex2);
			                     if(!schoolCheck.equals("초등학교")){
			                        schulSpclschlCheck = false;
			                     }else{
			                        schulSpclschlCheck = true;
			                        
			                     }
			                  }
			               }
			               if(schulSpclschlCheck){
			                  
			                  // 데이터 가공 Start
			                  if( line.indexOf("<AA_YMD>") > -1 ){ // 학사일정(sdate / edate 동일)
			                     iBegin = line.indexOf("<AA_YMD><![CDATA[")+17;
			                     iEnd = line.indexOf("]]></AA_YMD>");
			                     String date = line.substring(iBegin, iEnd);
			                     String schedulYear  = date.substring(0, 4);
			                     String schedulMonth = date.substring(4, 6);
			                     String schedulDate  = date.substring(6);
			                     insertMap.put("bgnde", schedulYear+"/"+schedulMonth+"/"+schedulDate);
			                     insertMap.put("endde", schedulYear+"/"+schedulMonth+"/"+schedulDate);
	
			                  }
			                  else if( line.indexOf("<EVENT_NM>") > -1 ){ // 일정 내용
			                     iBegin = line.indexOf("<EVENT_NM><![CDATA[")+19;
			                     iEnd = line.indexOf("]]></EVENT_NM>");
			                     String subject = line.substring(iBegin, iEnd);
			                     subject = subject.replaceAll("<br/>", "\n");
			                     insertMap.put("schdulCn", subject);
			                     insertMap.put("schdulTitle", subject);
	
			                  }
			                  else if( line.indexOf("</row>") > -1 ){ // 1개의 데이터 가공 완료
			                     insertMap.put("sysId", sysID);
			                     insertMap.put("bgndeTime", "00:00:00");
			                     insertMap.put("enddeTime", "00:00:00");
			                     insertMap.put("allday", "Y");
			                     insertMap.put("color", "");
	
							commonService.insertQuery("sch_sc_schdul.insertSchdulInfo", insertMap);
							insertMap = new HashMap<String, Object>();
						}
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
							System.out.println(year+"년 "+month+"월 학사일정이 등록되었습니다.");
							resultMap.put("result", "succ");
							check = true;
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
				log.error("행사일정 크롤링에 실패하였습니다", e.getCause());
			}

		} catch(IOException e) {
			count = -1;
			log.error("행사일정 크롤링에 실패하였습니다", e.getCause());
		} catch(Exception e) {
			count = -1;
			log.error("행사일정 크롤링에 실패하였습니다", e.getCause());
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

	public String schdulCrawling(HttpServletRequest request, HttpServletResponse response,CommonMap commonMap, ModelMap model) throws Exception {
		List<Map<String, Object>> selectList = commonService.selectList("sch_sc_schdul.selectCrawlingData", new HashMap<String, Object>());

		model.addAttribute("list", selectList);
		return "nfu/sch/crawling";
	}
	
	/**
	 * 엑셀 업로드 페이지
	 *
	 * @param commonMap
	 * @param model
	 * @param response
	 * @return
	 * @throws Exception
	 */
	public String excelUploadPage(String sysID,HttpServletRequest request, HttpServletResponse response ,CommonMap commonMap, ModelMap model) {
		//사용자 정보 설정
		Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);
	

		if (commonMap.get("sysId") != null) {
			sysID = (String) commonMap.get("sysId");
		} else {
			sysID = "";
		}

		model.addAttribute("commonMap", commonMap.getMap());
		model.addAttribute("content", "nfu/sch/co/sv/schdulExcelUpload.jsp");
		
		return CommonUtil.getSubLayoutPathBySysID(request, sysID);
		
	}
	
	/**
	 *  샘플 엑셀파일 다운
	 *
	 * @param request
	 * @param commonMap
	 * @param model
	 * @return 
	 */
	public void samepleExcelDownload(HttpServletRequest request, HttpServletResponse response, CommonMap paramMap)throws FileNotFoundException {

		String filePath = "co/sv/";
		String fileName = "학사일정_일괄등록양식.xlsx";
		excelFileDown(filePath,fileName, request, response);
	}
	
	public void excelFileDown(String fileExcelPath,String fileName, HttpServletRequest request, HttpServletResponse response) {

		// 파일경로 : filePath 파일이름 : fileName
		String filePath = Objects.toString(globalsProperties.getProperty("Globals.schFileStorePath") + "/" + fileExcelPath+ fileName, "");

		//경로 필터링
		filePath = getFilePathFilter(filePath);
		File file = new File(filePath);

		if (!file.exists()) {
			CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
			return;
		}

		if (!"".equals(filePath)) {
			
			//파일 변환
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
				CommonLog.debug(e, this.getClass(), "excelFileDown");
			} finally {

				if (fis != null) {

					try {
						fis.close();
						out.flush();
					} catch (IOException e) {
						CommonLog.debug(e, this.getClass(), "excelFileDown");
					}
				}
			}
		} else {
			CommonUtil.alertException(response, "존재하지 않는 파일입니다.");
			return;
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
	public void setDisposition(String filename, HttpServletRequest request, HttpServletResponse response)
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
	
	/**
	 * 파일 경로 필터
	 * @param data
	 * @return
	 * @throws Exception
	 */
	public String getFilePathFilter(String str) {
		  
		if(str == null) return "";
		
		String wTmp = new String(str);
		
		wTmp = wTmp.replaceAll("\\.\\./","/");
		
		return wTmp;
	}
	
	/**
 	 * 엑셀 등록
 	 *
 	 * @param request
 	 * @param commonmap
 	 * @param model
 	 * @return
 	 * @
 	 */
	public void insertCalendarUpload(String sysID,HttpServletRequest request, HttpServletResponse response, CommonMap commonMap, ModelMap model) {
 		
		try {
			Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, sysID);

			//관리 홈페이지 시스템 정보 호출
			Map<String, Object> SSmanageSysInfo = (Map<String, Object>) SystemSchSessionInfo.getSessionInfo(request, "SSmanageSysInfo");
			
			String sysId = "";
			if (commonMap.get("sysId") != null && commonMap.get("sysId") != "") {
				sysId = commonMap.get("sysId").toString();
			} else {
				sysId = SSmanageSysInfo.get("sysId").toString();
			}

			int upload = 0;
				// 	파일 업로드
			MultipartRequest multipartReq = (MultipartRequest) request;
			List fileList = schulFileUpload(request,multipartReq,commonMap,userInfo);
			
			Map fileMap = (Map)fileList.get(0);
			String filePath = (String) fileMap.get("fileStreCours");
			String file = (String) fileMap.get("streFileNm");
			String deleteFilePath = Objects.toString("/upload/ad/temp/" + file, "");
			
			String resultAt = "N";
			if (fileList.size() > 0) {
				String[] array = { "schdulTitle", "schdulCn", "bgnde", "endde", "color" };

				// 엑셀 파일 읽기
				List xlsxList = xlsxToListDiet(response, filePath, array);

				if (xlsxList.size() > 0) {
					// 일정 등록
					Map xlsxMap = new HashMap();
					for (int t = 0; t < xlsxList.size(); t++) {
						xlsxMap = (Map) xlsxList.get(t);
						//날짜형식 유효성 체크
						try {
							String bgTrue = AddonUtil.getMonthAndDayCalc(xlsxMap.get("bgnde").toString(),0,1,"/");
							String edTrue = AddonUtil.getMonthAndDayCalc(xlsxMap.get("endde").toString(),0,1,"/");
						}catch(Exception e){
							resultAt = "E";
						}
					}
					xlsxMap = new HashMap();
					if(!"E".equals(resultAt)) {
						for (int xl = 0; xl < xlsxList.size(); xl++) {
							xlsxMap = (Map) xlsxList.get(xl);
							xlsxMap.put("sysId",sysId);
							xlsxMap.put("bgndeTime","00:00:00");
							xlsxMap.put("enddeTime","00:00:00");
							xlsxMap.put("allday","Y");
							xlsxMap.put("menuId",commonMap.get("mi"));
							xlsxMap.put("mberId", AddonUtil.nvlEmpty(userInfo.get("mberId")+""));
							xlsxMap.put("insTy",commonMap.get("insTy"));
							
							upload += commonService.insertQuery("sch_sc_schdul.insertSchdulInfo", xlsxMap);
						}
					}
					// 결과값 설정
					if (upload != 0) {
						resultAt = "Y";
					} else {
						resultAt = "N";
					}

					// 업로드한 엑셀 파일 삭제
					commonFileService.fileDelete(deleteFilePath);
				} else {
					upload = 0;
				}
				commonMap.put("resultAt", resultAt);
			}
			else {
				CommonUtil.alertException(response, "유효하지 않은 요청입니다.");
				return;
			}
			
		
			
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "excelUpload");
		}

		PrintWriter out = null;
		Gson gson = new Gson();
		String json = gson.toJson(commonMap.getMap());

		try {
			response.setCharacterEncoding("utf-8");
			out = response.getWriter();
			out.print(json);
		} catch (IOException e) {
			CommonLog.debug(e, this.getClass(), "excelUpload");
		} finally {

			if (out != null) {
				out.flush();
				out.close();
			}
		}

		return;
 	}
	
	/**
	 * 엑셀파일 업로드
	 *
	 * @param request
	 * @param multipartReq
	 * @param commonMap
	 * @param SSuserInfo
	 * @return
	 */
	@SuppressWarnings({ "unchecked", "rawtypes" })
	public List schulFileUpload(HttpServletRequest request, MultipartRequest multipartReq, CommonMap commonMap, Map SSuserInfo) {

		List<Map<String, Object>> fileList = null;

		try {
			// 파일 업로드
			String fileExtFolder = "temp"; // 파일 확장 폴더
			commonMap.put("fileExtFolder", fileExtFolder);
			commonMap.put("fileSavePath", "ad");
			fileList = commonFileService.fileUpload(request, multipartReq.getFiles("file"), commonMap.getMap());

			if (fileList.size() > 0) {

				// 파일 정보 DB 입력
				for (int i = 0; i < fileList.size(); i++) {
					commonMap.putAll((Map<? extends String, ? extends Object>) fileList.get(i));
					String fileStreCours = fileList.get(i).get("fileStreCours").toString().replace(globalsProperties.getProperty("Globals.schFileRoot"), "");
					commonMap.put("fileStreCours", fileStreCours); // 파일 PATH 세팅
				}
			}
		} catch (SQLException | IOException e) {
			CommonLog.debug(e, this.getClass(), "histFileUpload");
		}

		return fileList;
	}
	
	/**
	 * XLSX 파일을 분석 식단
	 * 파일첨부할시 해당 엑셀파일을 분석한다.
	 * 
	 * @param response
	 * @param filePath : 파일경로
	 * @param String columArray :컬럼 아이디
	 * @return
	 */
	public List xlsxToListDiet(HttpServletResponse response, String filePath, String[] columArray) {

		FileInputStream fis = null;
		List xlsxList = new ArrayList();
		Map listMap = new HashMap();

		try {

			//경로 필터링
			String filePathTemp = getFilePathFilter(filePath);
			// 엑셀파일 호출
			fis = new FileInputStream(filePathTemp);
			XSSFWorkbook workbook = new XSSFWorkbook(fis);


			// 시트 수 (첫번째에만 존재하므로 0)
			// 만약 각 시트를 읽기위해서는 FOR문을 한번더 돌려준다
			XSSFSheet sheet = workbook.getSheetAt(0);
			
			CellStyle cellStyle = workbook.createCellStyle();
			XSSFDataFormat format = workbook.createDataFormat();
			cellStyle.setDataFormat(format.getFormat("yyyy-MM-dd"));

			// 행의 수
			int rows = sheet.getLastRowNum();
			// 종료여부 flag
			boolean breakYn = false;
			
			// 데이터 포멧터
			DataFormatter formatter = new DataFormatter();
			
			// 데이트 포맷
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy/MM/dd");

			// row 별  데이터 값 추출
			for (int rowIndex = 1; rowIndex <= rows; rowIndex++) {
				// 행을 읽는다
				XSSFRow row = sheet.getRow(rowIndex);

				// row 널 체크
				if (row == null) {
					break;
				} else {
					
					if (breakYn) {
						break;
					} else {
						// 컬럼별 데이터값 추출 시작
						int columArr = columArray.length;
						for (int index = 0; index < columArr; index++) {
							
							// 셀값을 읽는다
							XSSFCell cell = row.getCell(index);
							if(index == 0 && cell != null)
								cell.setCellStyle(cellStyle);
							String value = "";
							
							// 첫 컬럼의 첫 행이 널값일 경우, 종료.
							if (row.getCell(0) == null ) {
								breakYn = true;
								break;
								
							} else {
								// cell 값이 null 일경우 null 값 처리
								if (cell == null) {
									value = "";
								} else {
									
									// 타입별로 내용 읽기
									switch (cell.getCellType()) {
									case FORMULA:
										value = cell.getCellFormula();
										break;
									case NUMERIC:
										// 날짜형 예외
										if (DateUtil.isInternalDateFormat(cell.getCellStyle().getDataFormat())) {
											value = sdf.format(cell.getDateCellValue());
										}
										// 기타
										else {
											value = formatter.formatCellValue(cell);
										}
										break;
									case STRING:
										value = cell.getStringCellValue() + "";
										break;
									case BLANK:
										value = cell.getBooleanCellValue() + "";
										break;
									case ERROR:
										value = cell.getErrorCellValue() + "";
										break;
									default :
										break;
									}

									// 셀값이 공백일 경우, false , 공백 변환
	 	 							if ( index == 0 && value.equals("false") ) {
	 	 								breakYn = true;
										break;
	 	 							} else if ( value.equals("false") ) {
	 	 								value= "";
	 	 							}
								}
								
								// 해당 컬럼값
								value = value.trim();
								listMap.put(columArray[index], value);
								
							}
							
						}// 컬럼별 데이터값 추출 종료
						
						/* 데이터값 추출 종료여부 체크
						 * breakYn = false : xlsxList 추가
						 */
						if ( !breakYn ) {
							xlsxList.add(listMap);
							listMap = new HashMap();
						}
						
					} //데이터 추출 종료 여부 체크 종료

				} // row 널 체크

			}// row 별  데이터 값 추출 종료
			
			return xlsxList;
		} catch (IOException e) {
			CommonLog.debug(e, CommonUtil.class, "xlsxToList");
		} finally {
			if(fis != null){
				try {
					fis.close();
				} catch (IOException e) {
					CommonLog.debug(e, CommonUtil.class, "xlsxToList");
				}
			}
		}

		return xlsxList;
	}
}