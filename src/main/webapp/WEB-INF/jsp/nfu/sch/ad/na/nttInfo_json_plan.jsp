<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="org.json.simple.JSONArray"%>
<%@page import="org.json.simple.JSONObject"%>
<%@page import="java.io.PrintWriter"%>
<%@page import="com.google.gson.Gson"%>
<%@page import="org.egovframe.rte.psl.dataaccess.util.EgovMap"%>
<%@page import="egovframework.nfu.utlsch.CommonUtil"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
	//오늘의식단 목록
	List selectApiPlanInfoList = (List)request.getAttribute("selectApiPlanInfoList");
	// 게시물첨부파일목록
	List selectApiNttFileList = (List)request.getAttribute("selectApiNttFileList");
	// API연계유형
	String apiCntcTy = AddonUtil.nvlEmpty((String)request.getAttribute("apiCntcTy"));
	// API연계유형 메뉴코드로 변환
	String apiCntcTyCode = "";
	if(apiCntcTy.equals("D")){
		apiCntcTyCode = "food";
	}else if(apiCntcTy.equals("S")){
		apiCntcTyCode = "plan";
	}else{
		apiCntcTyCode = "bbs";
	}
	// 나이스코드
	String insttCode = AddonUtil.nvlEmpty((String)request.getAttribute("insttCode"));
	// 학교명
	String sysNm = AddonUtil.nvlEmpty((String)request.getAttribute("sysNm"));
	// 전송시간 
	String signDate = AddonUtil.getDateTime2();
	// 게시판아이디조회결과
	String bbsIdSearchResult = AddonUtil.nvlEmpty((String)request.getAttribute("bbsIdSearchResult"));
	// 게시물검색시작넘버
	int int_nttStart = (int)request.getAttribute("int_nttStart");
	
	// 게시물 출력정보
	JSONArray nttInfoList = new JSONArray();
	JSONObject resultInfo = new JSONObject();
	JSONObject nttStatusInfo = new JSONObject();
	
	// 검색전체카운트 정보 입력
	int searchTotalCo = 0;
	if(selectApiPlanInfoList != null && selectApiPlanInfoList.size()>0){
		searchTotalCo = selectApiPlanInfoList.size();
	}
	

	// API연계유형 : 메뉴코드
	nttStatusInfo.put("apiCntcTy", apiCntcTyCode);
	// 전송시간
	nttStatusInfo.put("signDate", signDate);
	// 기관코드 : 학교코드
	nttStatusInfo.put("schoolCode", insttCode);
	// 학교명
	nttStatusInfo.put("schoolName", sysNm);
	// 게시물카운트 수
	nttStatusInfo.put("searchTotalCo", searchTotalCo);
	// 게시판아이디조회결과
	nttStatusInfo.put("searchResult", bbsIdSearchResult);
	resultInfo.put("result",nttStatusInfo);
	
	if(selectApiPlanInfoList != null && selectApiPlanInfoList.size()>0){
		
		// 스킴(http,https)
		String scheme = AddonUtil.nvlEmpty(request.getScheme()); 
		// 서버정보
		String serverName = AddonUtil.nvlEmpty((String)request.getServerName());
		// 포트
		int serverPort = request.getServerPort();
		// 도메인정보(scheme제외)
		String serverNames = serverName;
		// 도메인정보
		String domainName = scheme+"://"+serverName;
		// 도메인정보 (http)
		String domainNameHttp = "http://"+serverName;
		// 도메인정보 (https)
		String domainNameHttps = "https://"+serverName;
		if(serverPort>80 && serverPort != 443){
			serverNames += ":"+serverPort;
			domainName += ":"+serverPort;
			domainNameHttp += ":"+serverPort;
			domainNameHttps += ":"+serverPort;
		}
		// 시스템정보획득
		String urlStatus = AddonUtil.nvlEmpty(""+request.getAttribute("javax.servlet.forward.request_uri"));
		String[] reqUrlStatus = AddonUtil.GetStringEleFromString(urlStatus, "/");
		String reqSysId = AddonUtil.nvlEmpty(""+reqUrlStatus[1],"");
		
		// 출력정보
		// mode	액션구분
		// uid	글번호
		// menuCode	"1(공지사항), 2(가정통신문), 3(오늘의식단), 4(학사일정)"
		// regDate	최초작성시간
		// schoolCode	기관코드
		// pushTitle	제목
		// writer	작성자
		// pushMsg	내용
		// schoolName	학교명
		// timeType	급식일경우만
		// targetDate	급식일
		// attachs	파일갯수
		// attachLink1	실제링크
		// attachName1	원본파일명
		// attachSize1	파일사이즈
		// attachLink2	실제링크
		// attachName2	원본파일명
		// attachSize2	파일사이즈
		// attachLink3	실제링크
		// attachName3	원본파일명
		// attachSize3	파일사이즈
		// attachLink4	실제링크
		// attachName4	원본파일명
		// attachSize4	파일사이즈
		// signDate	전송시간
		// SC_CODE	나이스코드
		
		for(int i=0; i<selectApiPlanInfoList.size(); i++){
			EgovMap selectApiPlanInfo = (EgovMap)selectApiPlanInfoList.get(i);
			
			// 학사일정 고유번호
			String schdulSeq = AddonUtil.nvlEmpty(""+selectApiPlanInfo.get("schdulSeq"));
			
			// 학사일정시작일
			String planDate = AddonUtil.nvlEmpty(""+selectApiPlanInfo.get("bgnde"));
			if(planDate.length()>10){
				planDate = planDate.substring(0,10);
			}
			// 학사일정종료일
			String planDateEnd = AddonUtil.nvlEmpty(""+selectApiPlanInfo.get("endde"));
			if(planDateEnd.length()>10){
				planDateEnd = planDateEnd.substring(0,10);
			}
			
			// 학사일정 시작시간
			String bgndeTime = AddonUtil.nvlEmpty(""+selectApiPlanInfo.get("bgndeTime"));
			// 학사일정 종료시간
			String enddeTime = AddonUtil.nvlEmpty(""+selectApiPlanInfo.get("enddeTime"));
			
			// 학사일정 시작일시
			String bgndeDate = planDate+" "+bgndeTime;
			// 학사일정 종료일시
			String enddeDate = planDateEnd+" "+enddeTime;

			// 일정관리 제목 
			String schdulTitle = AddonUtil.nvlEmpty(""+selectApiPlanInfo.get("schdulTitle"));
			// 일정관리 내용
			String schdulCn = AddonUtil.nvlEmpty(""+selectApiPlanInfo.get("schdulCn"));
			// 종일여부
			String alldayAt = AddonUtil.nvlEmpty(""+selectApiPlanInfo.get("alldayAt"),"N");
			// 일정색상
			String color = AddonUtil.nvlEmpty(""+selectApiPlanInfo.get("color"));
			String menuId = AddonUtil.nvlEmpty(""+selectApiPlanInfo.get("menuId"));		
			String sysDomn = AddonUtil.nvlEmpty(""+request.getAttribute("sysDomn"));
			String sysId = AddonUtil.nvlEmpty(""+request.getAttribute("sysId"));
			if(sysDomn.equals("")){
				sysDomn="helpsc.cne.go.kr";
			}
			String nttLink = "http://"+sysDomn+"/"+sysId+"/sv/schdulView/schdulDetailView.do?schdulSeq="+schdulSeq;
			if(!menuId.equals("")){
				nttLink = nttLink+"&mi="+menuId;
			}
			// 종일이 아닐 경우 해당시간 표기
			if(!alldayAt.equals("Y")){
				// 시작시간과 종료시간이 00:00:00 이 아닐 경우 표시
				if(!bgndeTime.equals("00:00:00") && !enddeTime.equals("00:00:00")){
					schdulCn += ",시간:"+bgndeTime+"~"+enddeTime;
				}
			}
			
			JSONObject nttInfo = new JSONObject();
			// 정수형 오버플로우 취약점 조치
			if (int_nttStart <= Integer.MAX_VALUE - selectApiPlanInfoList.size()) {
			   nttInfo.put("nttNo", int_nttStart + i);
			}
			
			nttInfo.put("nttLink",nttLink);
			// 학사일정 고유번호 : 글번호
			nttInfo.put("seq", schdulSeq);
			// 학사일정 제목 
			nttInfo.put("schdulTitle", schdulTitle);
			// 학사일정 내용
			nttInfo.put("schdulCn", schdulCn);
			// 종일여부
			nttInfo.put("alldayAt", alldayAt);
			// planDate 학사일정시작일
	    	nttInfo.put("planDate",planDate);
			// planDateEnd 학사일정종료일
	    	nttInfo.put("planDateEnd",planDateEnd);
			
			nttInfoList.add(nttInfo);
		}
	  
	}
	resultInfo.put("schdulList",nttInfoList);
	Gson gson = new Gson();
	String result = gson.toJson(resultInfo);
	result = result.replaceAll("\\\\u003d","=");
	result = result.replaceAll("\\\\u0026","&");
	out.println(result);
%>
