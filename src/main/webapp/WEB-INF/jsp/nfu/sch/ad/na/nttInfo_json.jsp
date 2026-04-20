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
	// 게시물추가컬럼정보
	List selectApiNttAditList = (List)request.getAttribute("selectApiNttAditList");
	// 게시물첨부파일목록
	List selectApiNttFileList = (List)request.getAttribute("selectApiNttFileList");
	// 게시물댓글목록
	List selectApiNttAnswerList = (List)request.getAttribute("selectApiNttAnswerList");
	
	// 게시물 출력정보
	JSONArray nttInfoList = new JSONArray();
	JSONObject nttStatusInfo = new JSONObject();
	
	// 검색전체카운트 정보 입력
	int searchTotalCo = 0;
	if(selectApiNttInfoList != null && selectApiNttInfoList.size()>0){
		searchTotalCo = selectApiNttInfoList.size();
	}
	nttStatusInfo.put("searchTotalCo", searchTotalCo);
	nttInfoList.add(nttStatusInfo);
	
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
		
		// 전체게시물카운트
		int selectApiNttTotalCo = Integer.parseInt(AddonUtil.nvlEmpty(""+request.getAttribute("selectApiNttTotalCo"),"0"));
		// 나머지카운트
		int quotientCo = Integer.parseInt(AddonUtil.nvlEmpty(""+request.getAttribute("quotientCo"),"0"));
		// 전체페이징카운트
		int totalPageCo = Integer.parseInt(AddonUtil.nvlEmpty(""+request.getAttribute("totalPageCo"),"0"));
		// 현재페이지
		int currPage = Integer.parseInt(AddonUtil.nvlEmpty(""+request.getAttribute("currPage"),"0"));
		// 현재페이지의 최대번호
		int currMaxNo = selectApiNttTotalCo;
		if(currPage == totalPageCo){
			currMaxNo = quotientCo;
		}

		// 출력정보
		// 공통정보
		// 게시판아이디 : bbsId
		// 해당게시판의 게시글고유번호(정렬기준) : nttUniqueSn
		
		// 게시물추가컬럼 : TAP_BM_BBS_ADIT
		// 추가컬럼명1 : aditColNm1
		// 추가컬럼명2 : aditColNm12
		// 추가컬럼명3 : aditColNm13
		// 추가컬럼명4 : aditColNm14
		// 추가컬럼명5 : aditColNm15
		// 추가컬럼명6 : aditColNm16
		// 추가컬럼명7 : aditColNm17
		// 추가컬럼명8 : aditColNm18
		// 추가컬럼명9 : aditColNm19
		// 추가컬럼명10 : aditColNm110

		// 게시물 : TCO_NA_NTT_MANAGE
		// 게시물 출력번호 : nttNo
		// 게시글 고유번호 : nttSn
		// 게시물 제목 : nttSj
		// 게시물 제목(암호화:base64) : encode(nttSj)
		// 게시물 내용 : nttCn
		// 게시물 내용(암호화:base64) : encode(nttCn)
		// 등록자 명 : regNm
		// 등록일 : regDt
		// 게시물 조회수 : nttRdcnt
		// 추가컬럼1 : aditCol1
		// 추가컬럼2 : aditCol2
		// 추가컬럼3 : aditCol3
		// 추가컬럼4 : aditCol4
		// 추가컬럼5 : aditCol5
		// 추가컬럼6 : aditCol6
		// 추가컬럼7 : aditCol7
		// 추가컬럼8 : aditCol8
		// 추가컬럼9 : aditCol9
		// 추가컬럼10 : aditCol10
		
		// 첨부파일 : TCO_NA_NTT_FILE
		// 첨부파일 출력번호 : fileNo + 카운트(1~)
		// 첨부파일 고유번호 : fileSn + 카운트(1~)
		// 첨부파일 명 : fileNm + 카운트(1~)
		// 첨부파일 이미지경로 : imgFlpth + 카운트(1~)
		// 첨부파일 다운로드경로 : flpthDwld + 카운트(1~)
		// 첨부파일 크기 : fileSize + 카운트(1~)
		// 첨부파일 다운로드횟수 : dwldCo + 카운트(1~)
		// 첨부파일 확장자 : extsn + 카운트(1~)
		// 첨부파일 파일 타입 : fileTy + 카운트(1~)
		// 첨부파일 전체갯수 : fileTotalCo

		// 게시물댓글 : TCO_NA_NTT_ANSWER
		// 게시물댓글 출력번호 : answerNo + 카운트(1~)
		// 게시물댓글 고유번호 : answerSn + 카운트(1~)
		// 게시물댓글 제목 : answerSj + 카운트(1~) 미사용제외
		// 게시물댓글 제목(암호화:base64) : encode(answerSj) + 카운트(1~) 미사용제외
		// 게시물댓글 내용 : answerCn + 카운트(1~)
		// 게시물댓글 내용(암호화:base64) : encode(answerCn) + 카운트(1~)
		// 게시물댓글 작성자명 : answerRegNm + 카운트(1~)
		// 게시물댓글 작성일 : answerRegDt + 카운트(1~)
		// 게시물댓글 전체갯수 : answerTotalCo
		
		// 추가컬럼명1~10
// 		String aditColNm1 = "";
// 		String aditColNm2 = "";
// 		String aditColNm3 = "";
// 		String aditColNm4 = "";
// 		String aditColNm5 = "";
// 		String aditColNm6 = "";
// 		String aditColNm7 = "";
// 		String aditColNm8 = "";
// 		String aditColNm9 = "";
// 		String aditColNm10 = "";
// 		// 추가컬럼사용유무1~10
// 		String aditColUseAt1 = "N";
// 		String aditColUseAt2 = "N";
// 		String aditColUseAt3 = "N";
// 		String aditColUseAt4 = "N";
// 		String aditColUseAt5 = "N";
// 		String aditColUseAt6 = "N";
// 		String aditColUseAt7 = "N";
// 		String aditColUseAt8 = "N";
// 		String aditColUseAt9 = "N";
// 		String aditColUseAt10 = "N";
		// 추가컬럼조회 사용시
// 		if(selectApiNttAditList != null){
// 			for(int i=0; i<selectApiNttAditList.size();i++){
// 				EgovMap selectApiNttAdit = (EgovMap)selectApiNttAditList.get(i);
// 				// 추가컬럼넘버
// 				String colNm = AddonUtil.nvlEmpty(""+selectApiNttAdit.get("colNm"));
// 				// 추가컬럼명칭
// 				String aditNm = AddonUtil.nvlEmpty(""+selectApiNttAdit.get("aditNm"));
// 				// 추가컬럼명1~10 설정
// 				if(colNm.equals("1")){
// 					aditColNm1 = aditNm;
// 					aditColUseAt1 = "Y";
// 				}else if(colNm.equals("2")){
// 					aditColNm2 = aditNm;
// 					aditColUseAt2 = "Y";
// 				}else if(colNm.equals("3")){
// 					aditColNm3 = aditNm;
// 					aditColUseAt3 = "Y";
// 				}else if(colNm.equals("4")){
// 					aditColNm4 = aditNm;
// 					aditColUseAt4 = "Y";
// 				}else if(colNm.equals("5")){
// 					aditColNm5 = aditNm;
// 					aditColUseAt5 = "Y";
// 				}else if(colNm.equals("6")){
// 					aditColNm6 = aditNm;
// 					aditColUseAt6 = "Y";
// 				}else if(colNm.equals("7")){
// 					aditColNm7 = aditNm;
// 					aditColUseAt7 = "Y";
// 				}else if(colNm.equals("8")){
// 					aditColNm8 = aditNm;
// 					aditColUseAt8 = "Y";
// 				}else if(colNm.equals("9")){
// 					aditColNm9 = aditNm;
// 					aditColUseAt9 = "Y";
// 				}else if(colNm.equals("10")){
// 					aditColNm10 = aditNm;
// 					aditColUseAt10 = "Y";
// 				}
// 			}
// 			// 추가컬럼명1~10 입력
// 			JSONObject nttAditInfo = new JSONObject();
// 			nttAditInfo.put("aditColNm1", aditColNm1);
// 			nttAditInfo.put("aditColNm2", aditColNm2);
// 			nttAditInfo.put("aditColNm3", aditColNm3);
// 			nttAditInfo.put("aditColNm4", aditColNm4);
// 			nttAditInfo.put("aditColNm5", aditColNm5);
// 			nttAditInfo.put("aditColNm6", aditColNm6);
// 			nttAditInfo.put("aditColNm7", aditColNm7);
// 			nttAditInfo.put("aditColNm8", aditColNm8);
// 			nttAditInfo.put("aditColNm9", aditColNm9);
// 			nttAditInfo.put("aditColNm10", aditColNm10);
// 			nttInfoList.add(nttAditInfo);
// 		}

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
			// 게시물 조회수
			String nttRdcnt = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("nttRdcnt"));
			JSONObject nttInfo = new JSONObject();
			// 게시판아이디
			nttInfo.put("bbsId", bbsId);
			// 해당게시판의 게시글고유번호(정렬기준)
			nttInfo.put("nttUniqueSn", nttUniqueSn);
			// 게시물 출력번호
			nttInfo.put("nttNo", currMaxNo);
			// 게시글 고유번호
			nttInfo.put("nttSn", nttSn);
			// 게시물 제목 
			nttInfo.put("nttSj", nttSj);
			// 게시물 제목(암호화:base64)
			nttInfo.put("encode(nttSj)", nttSj);
			// 게시물 내용
			nttInfo.put("nttCn", nttCn);
			// 게시물 내용(암호화:base64)
			nttInfo.put("encode(nttCn)", nttCn);
			// 등록자 명
			nttInfo.put("regNm", regNm);
			// 등록일
			nttInfo.put("regDt", regDt);
			// 게시물 조회수
			nttInfo.put("nttRdcnt", nttRdcnt);
			
			// 추가컬럼정보입력1~10
// 			if(aditColUseAt1.equals("Y")){
// 				String aditCol1 = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("aditCol1"));
// 				nttInfo.put("aditCol1", aditCol1);
// 			}
// 			if(aditColUseAt2.equals("Y")){
// 				String aditCol2 = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("aditCol2"));
// 				nttInfo.put("aditCol2", aditCol2);
// 			}
// 			if(aditColUseAt3.equals("Y")){
// 				String aditCol3 = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("aditCol3"));
// 				nttInfo.put("aditCol3", aditCol3);
// 			}if(aditColUseAt4.equals("Y")){
// 				String aditCol4 = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("aditCol4"));
// 				nttInfo.put("aditCol4", aditCol4);
// 			}
// 			if(aditColUseAt5.equals("Y")){
// 				String aditCol5 = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("aditCol5"));
// 				nttInfo.put("aditCol5", aditCol5);
// 			}
// 			if(aditColUseAt6.equals("Y")){
// 				String aditCol6 = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("aditCol6"));
// 				nttInfo.put("aditCol6", aditCol6);
// 			}
// 			if(aditColUseAt7.equals("Y")){
// 				String aditCol7 = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("aditCol7"));
// 				nttInfo.put("aditCol7", aditCol7);
// 			}
// 			if(aditColUseAt8.equals("Y")){
// 				String aditCol8 = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("aditCol8"));
// 				nttInfo.put("aditCol8", aditCol8);
// 			}
// 			if(aditColUseAt9.equals("Y")){
// 				String aditCol9 = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("aditCol9"));
// 				nttInfo.put("aditCol9", aditCol9);
// 			}
// 			if(aditColUseAt10.equals("Y")){
// 				String aditCol10 = AddonUtil.nvlEmpty(""+selectApiNttInfo.get("aditCol10"));
// 				nttInfo.put("aditCol10", aditCol10);
// 			}
			
			// 첨부파일조회 사용시
			if(selectApiNttFileList != null){ 
				int fileCount = 0;
				for(int j=0; j<selectApiNttFileList.size(); j++){
					EgovMap selectApiNttFile = (EgovMap)selectApiNttFileList.get(j);
					// 해당게시판의 게시글고유번호(검색용 첨부파일기준) 
					int selectApiNttFile_nttUniqueSn = Integer.parseInt(AddonUtil.nvlEmpty(""+selectApiNttFile.get("nttUniqueSn"),"0"));
					String selectApiNttFile_nttSn = AddonUtil.nvlEmpty(""+selectApiNttFile.get("nttSn"),"0");
					// 첨부파일 경로
					String flpth = AddonUtil.nvlEmpty(""+selectApiNttFile.get("flpth"));
					String fileNm2 = AddonUtil.nvlEmpty(""+selectApiNttFile.get("fileNm"));
					// 첨부파일 경로가 없을 경우 패스
					if(flpth.equals("")){
						continue;
					}
					System.out.println("############"+fileNm2 +"@"+ nttUniqueSn +"@"+ selectApiNttFile_nttUniqueSn );
					// 해당게시판의 게시글고유번호(검색용 첨부파일기준)과 기존 해당게시판의 게시글고유번호 비교
						if(nttSn.equals(selectApiNttFile_nttSn)){
							++fileCount;
							// 첨부파일 고유번호
							String fileSn = AddonUtil.nvlEmpty(""+selectApiNttFile.get("fileSn"));
							// 첨부파일 명
							String fileNm = AddonUtil.nvlEmpty(""+selectApiNttFile.get("fileNm"));
							// 첨부파일 다운로드경로
							String flpthDwld = domainNameHttps+"/common/nttFileDownload.do?fileKey="+CommonUtil.encryptAes(fileSn);
							// 첨부파일 크기
							String fileSize = AddonUtil.nvlEmpty(""+selectApiNttFile.get("fileSize"));
							// 첨부파일 다운로드횟수
							String dwldCo = AddonUtil.nvlEmpty(""+selectApiNttFile.get("dwldCo"));
							// 첨부파일 확장자
							String extsn = AddonUtil.nvlEmpty(""+selectApiNttFile.get("extsn"));
							// 첨부파일 파일 타입
							String fileTy = AddonUtil.nvlEmpty(""+selectApiNttFile.get("fileTy"));
							// 첨부파일 이미지경로
							String imgFlpth = "";
							if(fileTy.equals("img")){
								imgFlpth = domainNameHttps+"/"+reqSysId+"/ntt/api/json/nttInfoImg.do?ntx="+CommonUtil.encryptAes(flpth);
							}
							
							// 첨부파일 출력번호
							nttInfo.put("fileNo"+fileCount, fileCount);
							// 첨부파일 고유번호
							nttInfo.put("fileSn"+fileCount, fileSn);
							// 첨부파일 명
							nttInfo.put("fileNm"+fileCount, fileNm);
							// 첨부파일 다운로드경로
							nttInfo.put("flpthDwld"+fileCount, flpthDwld);
							// 첨부파일 크기
							nttInfo.put("fileSize"+fileCount, fileSize);
							// 첨부파일 다운로드횟수
							nttInfo.put("dwldCo"+fileCount, dwldCo);
							// 첨부파일 확장자
							nttInfo.put("extsn"+fileCount, extsn);
							// 첨부파일 파일 타입
							nttInfo.put("fileTy"+fileCount, fileTy);
							// 첨부파일 이미지경로
							nttInfo.put("imgFlpth"+fileCount, imgFlpth);
						}
					nttInfo.put("fileTotalCo", fileCount);
				}
			}
			
			// 댓글조회 사용시
			nttInfoList.add(nttInfo);
			// 현재페이지의 최대번호 갱신
			currMaxNo--;
		}
	  
	}
	Gson gson = new Gson();
	String result = gson.toJson(nttInfoList);
	result = result.replaceAll("\\\\u003d","=");
	out.println(result);
%>
