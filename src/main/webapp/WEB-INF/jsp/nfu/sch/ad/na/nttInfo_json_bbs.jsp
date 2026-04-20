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


	// 게시물목록
	List selectApiNttInfoList = (List)request.getAttribute("selectApiNttInfoList");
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
	JSONObject resultInfo = new JSONObject();
	JSONObject nttStatusInfo = new JSONObject();
	
	// 검색전체카운트 정보 입력
	int searchTotalCo = 0;
	if(selectApiNttInfoList != null && selectApiNttInfoList.size()>0){
		searchTotalCo = selectApiNttInfoList.size();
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
// 	nttStatusInfo.put("searchResult", bbsIdSearchResult);
	
	resultInfo.put("result",nttStatusInfo);
	
	if(selectApiNttInfoList != null && selectApiNttInfoList.size()>0){
		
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
		
		for(int i=0; i<selectApiNttInfoList.size(); i++){
			EgovMap selectApiNttInfo = (EgovMap)selectApiNttInfoList.get(i);
			// 게시판아이디
			String bbsId = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("bbsId"));
			// 해당게시판의 게시글고유번호(정렬기준)
			int nttUniqueSn = Integer.parseInt(AddonUtil.nvlEmpty(""+selectApiNttInfo.get("nttUniqueSn"),"0"));
			// 게시글 고유번호
			String nttSn = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("nttSn"));
			// 게시물 제목 
			String nttSj = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("nttSj"));
			// 게시물 내용
			String nttCn = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("nttCn"));
			// 등록자 명
			String regNm = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("regNm"));
			// 등록일
			String regDt = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("regDt"));
			String atchmnflDwldUseAt = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("atchmnflDwldUseAt"));
			String menuId = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("menuId"));					
			String sysDomn = AddonUtil.nvlEmpty(""+request.getAttribute("sysDomn"));
			String sysId = AddonUtil.nvlEmpty(""+request.getAttribute("sysId"));
			if(sysDomn.equals("")){
				sysDomn="helpsc.cne.go.kr";
			}
			String nttLink = "http://"+sysDomn+"/"+sysId+"/na/ntt/selectNttInfo.do?mi="+menuId+"&"+"nttSn="+nttSn;
			JSONObject nttInfo = new JSONObject();
			// 게시판아이디
			nttInfo.put("bbsId", bbsId);
			nttInfo.put("nttLink",nttLink);
			
			// 정수형 오버플로우 취약점 조치
			if (int_nttStart <= Integer.MAX_VALUE - selectApiNttInfoList.size()) {
			   nttInfo.put("nttNo", int_nttStart + i);
			}
			
			// 게시글 고유번호 : 글번호
			nttInfo.put("seq", nttSn);
			// 게시물 제목 
			nttInfo.put("nttSj", nttSj);
			// 게시물 내용
			nttInfo.put("nttCn", nttCn);
			// 등록자 명 : 작성자
			nttInfo.put("writer", regNm);
			// 등록일 : 최초작성시간
			nttInfo.put("regDate", regDt);
			
			// 첨부파일조회 사용시
			int fileCount = 0;
			for(int j=0; j<selectApiNttFileList.size(); j++){
				EgovMap selectApiNttFile = (EgovMap)selectApiNttFileList.get(j);
				// 해당게시판의 게시글고유번호(검색용 첨부파일기준) 
// 				int selectApiNttFile_nttUniqueSn = Integer.parseInt(AddonUtil.nvlEmpty(""+selectApiNttFile.get("nttUniqueSn"),"0"));
				String fileNttSn = AddonUtil.nvlEmpty(""+selectApiNttFile.get("nttSn"));
				// 첨부파일 경로
				String flpth = AddonUtil.nvlEmpty(""+selectApiNttFile.get("flpth"));
				// 첨부파일 경로가 없을 경우 패스
				if(flpth.equals("")){
					continue;
				}
				// 해당게시판의 게시글고유번호(검색용 첨부파일기준)과 기존 해당게시판의 게시글고유번호 비교
// 				if(nttUniqueSn >= selectApiNttFile_nttUniqueSn){
					if(nttSn.equals(fileNttSn) && atchmnflDwldUseAt.equals("Y")){
						++fileCount;
						// 첨부파일 고유번호
						String fileSn = AddonUtil.nvlEmpty(""+selectApiNttFile.get("fileSn"));
						// 첨부파일 명
						String fileNm = AddonUtil.nvlEmpty(""+selectApiNttFile.get("fileNm"));
						// 첨부파일 다운로드경로
						String flpthDwld = domainName+"/common/nttFileDownload.do?fileKey="+CommonUtil.encryptAes(fileSn);
						// 첨부파일 크기
						String fileSize = AddonUtil.nvlEmpty(""+selectApiNttFile.get("fileSize"));
						// 첨부파일 다운로드횟수
						String dwldCo = AddonUtil.nvlEmpty(""+selectApiNttFile.get("dwldCo"));
						// 첨부파일 확장자
						String extsn = AddonUtil.nvlEmpty(""+selectApiNttFile.get("extsn"));
						// 첨부파일 파일 타입
						String fileTy = AddonUtil.nvlEmpty(""+selectApiNttFile.get("fileTy"));
// 						// 첨부파일 이미지경로
// 						String imgFlpth = "";
// 						if(fileTy.equals("img")){
// 							imgFlpth = domainName+"/"+reqSysId+"/ntt/api/json/nttInfoImg.do?ntx="+CommonUtil.encryptAes(flpth);
// 						}
						
// 						// 실제링크
// 						String attachLink = "";
// 						if(imgFlpth.equals("")){
// 							attachLink = flpthDwld;
// 						}else{
// 							attachLink = imgFlpth;
// 						}
						// 첨부파일 출력번호
// 						nttInfo.put("attachNo"+fileCount, fileCount);
						// 실제링크
						nttInfo.put("attachLink"+fileCount, flpthDwld);
						// 실제링크(실제경로)
						nttInfo.put("attachPath"+fileCount, flpth);
						// 첨부파일 명 : 원본파일명
						nttInfo.put("attachName"+fileCount, fileNm);
						// 첨부파일 크기 : 파일사이즈
						nttInfo.put("attachSize"+fileCount, fileSize);
						
						nttInfo.put("extsn"+fileCount,extsn);
					}
// 				}else{
// 					break;
// 				}
				nttInfo.put("fileCount", fileCount);
			}
			nttInfoList.add(nttInfo);
		}
	  
	}
	resultInfo.put("nttList",nttInfoList);
	Gson gson = new Gson();
	String result = gson.toJson(resultInfo);
	result = result.replaceAll("\\\\u003d","=");
	result = result.replaceAll("\\\\u0026","&");
	out.println(result);
%>
