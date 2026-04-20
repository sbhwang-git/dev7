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
	List selectApiDietInfoList = (List)request.getAttribute("selectApiDietInfoList");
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
	
	// 기관코드(학교코드)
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
	JSONObject nttStatusInfo = new JSONObject();
	
	// 검색전체카운트 정보 입력
	int searchTotalCo = 0;
	if(selectApiDietInfoList != null && selectApiDietInfoList.size()>0){
		searchTotalCo = selectApiDietInfoList.size();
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
	
	nttInfoList.add(nttStatusInfo);
	
	if(selectApiDietInfoList != null && selectApiDietInfoList.size()>0){
		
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
		// seq 글번호
		// apiCntcTy	"N(공지사항),H(가정통신문),D(오늘의식단),S(학사일정)"
		// schoolCode	기관코드
		// schoolName	학교명
		// date	급식일
		// dietCn 식단내용
		// dietTy 식단구분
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
		
		for(int i=0; i<selectApiDietInfoList.size(); i++){
			EgovMap selectApiDietInfo = (EgovMap)selectApiDietInfoList.get(i);
			// 오늘의식단 고유번호
			String dietSeq = AddonUtil.nvlEmpty(""+selectApiDietInfo.get("dietSeq"));
			// 오늘의식단 일자
			String dietDate = AddonUtil.nvlEmpty(""+selectApiDietInfo.get("dietDate"));
			// 오늘의식단 유형
			String dietTy = AddonUtil.nvlEmpty(""+selectApiDietInfo.get("dietTy"));
			// 오늘의식단 제목 
			String dietSj = dietDate+"일자 ("+dietTy+")";
			// 오늘의식단 내용
			String dietCn = AddonUtil.nvlEmpty(""+selectApiDietInfo.get("dietCn"));
			
			String regDt = AddonUtil.nvlEmpty(""+selectApiDietInfo.get("regDt"));
			// 게시물 조회수
            
			JSONObject nttInfo = new JSONObject();
			
			// 정수형 오버플로우 취약점 조치
			if (int_nttStart <= Integer.MAX_VALUE - selectApiDietInfoList.size()) {
			   nttInfo.put("nttNo", int_nttStart + i);
			}
			
			// 오늘의식단 고유번호 : 글번호
			nttInfo.put("seq", dietSeq);
			// 식단구분
			nttInfo.put("dietTy",dietTy);
			// 식단내용
			nttInfo.put("dietCn",dietCn);
			//식단일자
			nttInfo.put("date", dietDate);
			
			// 파일번호
			String imageId = AddonUtil.nvlEmpty(""+selectApiDietInfo.get("imageId"));
// 			// 파일경로
			String filePath = AddonUtil.nvlEmpty(""+selectApiDietInfo.get("filePath"));
// 			// 파일명
			String orignlFileNm = AddonUtil.nvlEmpty(""+selectApiDietInfo.get("orignlFileNm"));
// 			// 파일확장자
			String fileExtsn = AddonUtil.nvlEmpty(""+selectApiDietInfo.get("fileExtsn")).toLowerCase();
// 			// 파일크기
			String fileSize = AddonUtil.nvlEmpty(""+selectApiDietInfo.get("fileSize"));
			
			// 파일카운트
// 			int fileCount = 0;
// 			if(!imageId.equals("")){
// 				fileCount = 1;
// 			}
// 			if(fileCount > 0){
// 				// 첨부파일 다운로드경로
// 				String flpthDwld = domainNameHttps+"/common/api/fileDownload.do?fileKey="+CommonUtil.encryptAes(imageId);
// 				// 첨부파일 파일 타입
// 				String fileTy = "";
// 				if(fileExtsn.equals("jpg") || fileExtsn.equals("gif") || fileExtsn.equals("bmp") || 
// 						fileExtsn.equals("jpeg") || fileExtsn.equals("png")){
// 					fileTy = "img";
// 				}
// 				// 첨부파일 이미지경로
// 				String imgFlpth = "";
// 				if(fileTy.equals("img")){
// 					imgFlpth = domainNameHttps+"/"+reqSysId+"/ntt/api/json/nttInfoImg.do?ntx="+CommonUtil.encryptAes(filePath);
// 				}
				
// 				// 실제링크
// 				String attachLink = "";
// 				if(imgFlpth.equals("")){
// 					attachLink = flpthDwld;
// 				}else{
// 					attachLink = imgFlpth;
// 				}
// 				// 첨부파일 출력번호
// 				nttInfo.put("attachNo"+fileCount, fileCount);
// 				// 실제링크
// 				nttInfo.put("attachLink"+fileCount, attachLink);
// 				// 실제링크(실제경로)
// 				nttInfo.put("attachLink_"+fileCount, filePath);
// 				// 첨부파일 고유번호
// 				//nttInfo.put("fileSn"+fileCount, fileSn);
// 				// 첨부파일 명 : 원본파일명(암호화:base64)
// 				nttInfo.put("attachName"+fileCount, orignlFileNm);
// 				// 첨부파일 명 : 원본파일명
// 				nttInfo.put("attachName"+fileCount+"_", orignlFileNm);
// 				// 첨부파일 크기 : 파일사이즈
// 				nttInfo.put("attachSize"+fileCount, fileSize);
// 				// 첨부파일 확장자
// 				nttInfo.put("extsn"+fileCount, fileExtsn);
// 				// 첨부파일 파일 타입
// 				nttInfo.put("fileTy"+fileCount, fileTy);
// 				// 첨부파일 이미지경로
// 				nttInfo.put("imgFlpth"+fileCount, imgFlpth);
// 				nttInfo.put("attachs", fileCount);
// 			}
			nttInfoList.add(nttInfo);
		}
	  
	}
	Gson gson = new Gson();
	String result = gson.toJson(nttInfoList);
	result = result.replaceAll("\\\\u003d","=");
	out.println(result);
%>
