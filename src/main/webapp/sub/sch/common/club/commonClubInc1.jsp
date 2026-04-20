<%@page import="java.text.DecimalFormat"%>
<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ page import="egovframework.nfu.utlsch.CommonGlobals"%>
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page	import="egovframework.nfu.utlsch.CommonAuth"%>
<%@page	import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@ page import="egovframework.nfu.utlsch.WebFilterUtil" %>
<%@page	import="java.util.Map"%>
<%@ page import="java.io.File" %>
<%
	// 문서 수집에 관한 설정
	String getherCheck = "5";
	String getherType = "";
	// 전체허용
	if(getherCheck.equals("1")){
		getherType = "<meta name=\"Robots\" content=\"ALL\"/>";
	}
	// 현재 문서 수집 O 현재문서 내의 링크된 문서 수집 O
	else if(getherCheck.equals("2")){
		getherType = "<meta name=\"Robots\" content=\"index,follow\"/>";
	}
	// 현재 문서 수집 X 현재문서 내의 링크된 문서 수집 O
	else if(getherCheck.equals("3")){
		getherType = "<meta name=\"Robots\" content=\"noindex,follow\"/>";
	}
	// 현재 문서 수집 O 현재문서 내의 링크된 문서 수집 X(기본값)
	else if(getherCheck.equals("4")){
		getherType = "<meta name=\"Robots\" content=\"index,nofollow\"/>";
	}
	// 현재 문서 수집 X 현재문서 내의 링크된 문서 수집 X 
	else if(getherCheck.equals("5")){
		getherType = "<meta name=\"Robots\" content=\"noindex,nofollow\"/>";
	}
	
	// 시스템정보획득
	String urlStatus = AddonUtil.nvlEmpty((String)request.getAttribute("javax.servlet.forward.request_uri"));
	String[] reqUrlStatus = AddonUtil.GetStringEleFromString(urlStatus, "/");
	String reqSysId = (String)AddonUtil.nvlEmpty(reqUrlStatus[1],"");
	
	// 시스템유지 기본정보
	String ssId = AddonUtil.nvlEmpty((String)session.getAttribute("ssId"));
	
	// 동아리 clubHmpgId(동아리아이디)
	String clubHmpgId = AddonUtil.nvlEmpty((String)request.getAttribute("clubHmpgId"));
	
	// 동아리정보
	Map SSclubHmpgInfo = (Map)session.getAttribute(ssId+"_SSclubHmpgInfo_"+clubHmpgId);
	
	// 동아리 회원정보
	Map SSchMberInfo = (Map)session.getAttribute(ssId+"_SSchMberInfo_"+clubHmpgId);
	
	// 동아리 관리자계정정보
	Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
	
	// 동아리정보
	// 동아리 title(타이틀)
	String clubTitle = "";
	// 동아리 sysNm(홈페이지명)
	String clubSysNm = "";
	// 동아리 clubHmpgNm(동아리명)
	String clubHmpgNm = "";
	// 동아리 clubDivNm(동아리반구분)
	String clubDivNm = "";
	// 비회원접속여부 
	String clubAccesAt = "";
	// 동아리 clubTmplatId(템플릿아이디)
	String clubTmplatId = "";
	// 동아리 개설일
	String clubConfmDt = "";
	// 동아리 관리지명
	String clubMberNm = "";
	// 동아리 clubReprsnt(우리반 급훈)
	String clubReprsnt = "";
	// 동아리 메인이미지 아이디
	String clubImgId = "";
	// 동아리 메인이미지 정보
	Map clubImgInfo = null;
	// 동아리 메인이미지 파일경로
	String clubImgInfoFilePath = "";
	// 동아리 메인이미지 파일명
	String clubImgInfoOrignlFileNm = "";
	// 동아리 메인이미지 파일넓이
	String clubImgInfoFileWidth = "";
	// 동아리 메인이미지 파일높이
	String clubImgInfoFileHeight = "";
	if(SSclubHmpgInfo != null){
		// 동아리 sysNm(홈페이지명)
		clubSysNm = AddonUtil.nvlEmpty(""+SSclubHmpgInfo.get("sysNm"));
		
		if(clubSysNm.indexOf("_")>0){
			clubSysNm = clubSysNm.substring(clubSysNm.indexOf("_")+1,clubSysNm.length());
		}
		
		// 동아리 clubHmpgNm(동아리명)
		clubHmpgNm = AddonUtil.nvlEmpty(""+SSclubHmpgInfo.get("clubHmpgNm"));
		
		// 동아리 title(타이틀)
		if(!clubSysNm.equals("")){
			clubTitle += clubSysNm;
		}
		if(!clubHmpgNm.equals("")){
			clubTitle += " "+clubHmpgNm;
		}
		
		// 비회원접속여부 
		clubAccesAt = AddonUtil.nvlEmpty(""+SSclubHmpgInfo.get("clubAccesAt"));
		
		// 동아리 clubTmplatId(템플릿아이디)
		clubTmplatId = AddonUtil.nvlEmpty(""+SSclubHmpgInfo.get("clubTmplatId"),"00081");
		
		// 동아리 개설일
		clubConfmDt = AddonUtil.nvlEmpty(""+SSclubHmpgInfo.get("clubConfmDt"));
		
		// 동아리 관리지명()
		clubMberNm = AddonUtil.nvlEmpty(""+SSclubHmpgInfo.get("mberNm"));
		
		// 동아리 clubReprsnt(우리반 급훈)
		clubReprsnt = AddonUtil.clean(AddonUtil.nvlEmpty(""+SSclubHmpgInfo.get("clubIntrcn")));
		
		// 동아리 메인이미지 아이디
		clubImgId = AddonUtil.nvlEmpty(""+SSclubHmpgInfo.get("clubImgId"),"N");
		
		// 동아리 메인이미지 정보가 존재(메인이미지 아이디,실제파일정보)하고 해당파일이 존재할 경우에만 파일정보 전송
		clubImgInfo = (Map)SSclubHmpgInfo.get("clubImgInfo");
		if(clubTmplatId.equals("00083")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cb/template/00083/main/M_visual.jpg";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "사랑을 실천하는 행복한 우리반";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "364px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "529px";
		}else if(clubTmplatId.equals("00084")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00084/main/084_m_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "바르게 건강하게 지혜롭게 성장하는 우리반 친구들";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "960px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "340px";
		}else if(clubTmplatId.equals("00082")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cb/template/00082/main/082_m_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "바르게 건강하게 지혜롭게 성장하는 우리반 친구들";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "960px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "340px";
		}else if(clubTmplatId.equals("00085")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cb/template/00085/main/M_visual2.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "또 하나의 따뜻한 공간, 함께하는 우리반 동아리카페입니다."
								+"이제 언제 어디서나 여러분의 반 친구를 만나 이야기를 나누고 함께 할 수 있습니다."
								+"모두가 함께하는 즐겁고 행복한 인터넷 공간~ 우리동아리 카페입니다.";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "706px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "194px";
		}else if(clubTmplatId.equals("00086")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00086/main/M_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "지혜롭고 슬기로운 행복한 어린이";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "980px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "260px";
		}else if(clubTmplatId.equals("00087")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00087/main/M_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "꿈과 사랑이 가득한 행복한 우리반";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "444px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "434px";
		}else if(clubTmplatId.equals("00088")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00088/main/M_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "따뜻한 마음으로 소통하는 우리반 이야기";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "444px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "434px";
		}else if(clubTmplatId.equals("00089")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00089/main/M_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "꿈과 사랑이 가득한 행복한 우리반";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "670px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "334px";
		}else if(clubTmplatId.equals("00090")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00090/main/M_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "꿈과 사랑을 가꾸는 행복한 우리반";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "720px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "430px";
		}else if(clubTmplatId.equals("00091")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00091/main/M_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "꿈과 사랑이 가득한 행복한 우리반";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "740px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "260px";
		}else if(clubTmplatId.equals("00092")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00092/main/M_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "꿈과 사랑이 가득한 행복한 우리반";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "740px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "260px";
		}else if(clubTmplatId.equals("00093")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00093/main/M_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "사랑과 꿈이 가득한 행복한 우리반";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "740px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "260px";
		}else if(clubTmplatId.equals("00094")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00094/main/M_visual2.jpg";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "꿈과 사랑이 가득한 행복한 우리반";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "773px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "169px";
		}else if(clubTmplatId.equals("00095")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00095/main/M_visual2.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "또 하나의 따뜻한 공간, 함께하는 우리반 동아리입니다."
								+"이제 언제 어디서나 여러분의 반 친구를 만나 이야기를 나누고 함께 할 수 있습니다."
								+"모두가 함께하는 즐겁고 행복한 동아리입니다.";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "703px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "193px";
		}else if(clubTmplatId.equals("00096")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00096/main/M_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "즐겁고 신나는 우리반 이야기";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "730px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "260px";
		}else if(clubTmplatId.equals("00097")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00097/main/M_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "740px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "249px";
		}else if(clubTmplatId.equals("00098")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00098/main/M_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "꿈과 사랑을 가꾸는 행복한 우리반";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "745px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "420px";
		}else if(clubTmplatId.equals("00099")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00099/main/M_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "꿈과 사랑이 가득한 행복한 우리반";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "444px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "434px";
		}else if(clubTmplatId.equals("00100")){
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00100/main/M_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "사랑이 넘치고 꿈이 있는 행복한 우리반";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "731px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "220px";
		}else if(clubTmplatId.equals("00131")){
			// 학급홈페이지 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00131/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clubImgInfoOrignlFileNm = "사랑이 넘치고 꿈이 있는 행복한 우리반";
		}else if(clubTmplatId.equals("00132")){
			// 학급홈페이지 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00132/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clubImgInfoOrignlFileNm = "지혜롭고 슬기로운 행복한 어린이";
		}else if(clubTmplatId.equals("00133")){
			// 학급홈페이지 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00133/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clubImgInfoOrignlFileNm = "사랑과 꿈을 키우는 행복한 우리반";
		}else if(clubTmplatId.equals("00134")){
			// 학급홈페이지 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00134/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clubImgInfoOrignlFileNm = "미래를 꿈꾸고 계획하는 행복한 우리반";
		}else if(clubTmplatId.equals("00135")){
			// 학급홈페이지 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00135/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clubImgInfoOrignlFileNm = "세계를 품고 미래로 나아가는 사람이 되자";
		}else if(clubTmplatId.equals("00136")){
			// 학급홈페이지 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00136/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clubImgInfoOrignlFileNm = "사랑이 넘치고 꿈이 있는 행복한 우리반";
		}else if(clubTmplatId.equals("00137")){
			// 학급홈페이지 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00137/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clubImgInfoOrignlFileNm = "밝은 미래를 꿈꾸는 행복한 우리반";
		}else if(clubTmplatId.equals("00138")){
			// 학급홈페이지 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00138/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clubImgInfoOrignlFileNm = "꿈을 향해 달려가는 슬기로운 우리반";
		}else if(clubTmplatId.equals("00139")){
			// 학급홈페이지 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00139/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clubImgInfoOrignlFileNm = "스스로 익히고 바르게 행동하자";
		}else if(clubTmplatId.equals("00140")){
			// 학급홈페이지 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00140/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clubImgInfoOrignlFileNm = "서로 도우며 함께 성장하는 좋은 우리반";
		}
		// 기타 표준
		else{
			// 동아리 메인이미지 파일경로
			clubImgInfoFilePath = "/images/sch/co/cv/template/00081/main/081_m_visual.png";
			// 동아리 메인이미지 파일명
			clubImgInfoOrignlFileNm = "꿈과 사랑이 가득한 행복한 우리반";
			// 동아리 메인이미지 파일넓이
			clubImgInfoFileWidth = "740px";
			// 동아리 메인이미지 파일높이
			clubImgInfoFileHeight = "260px";
		}
		if(!clubImgId.equals("") && clubImgInfo != null){
			File target_clubImgInfoFilePath = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.schFileRoot")+clubImgInfo.get("filePath")));
			boolean isExists = target_clubImgInfoFilePath.exists(); 
			if(isExists) { 
				// 동아리 메인이미지 파일경로
				clubImgInfoFilePath = ""+clubImgInfo.get("filePath");
				// 동아리 메인이미지 파일명
				clubImgInfoOrignlFileNm = ""+clubImgInfo.get("orignlFileNm");
			}
		}
		
	}
	// 동아리정보
	request.setAttribute("SSclubHmpgInfo", SSclubHmpgInfo);
	
	// 동아리 title(타이틀)
	request.setAttribute("clubTitle", clubTitle);
	
	// 동아리 sysNm(홈페이지명)
	request.setAttribute("clubSysNm", clubSysNm);
	
	// 동아리 clubHmpgNm(동아리명)
	request.setAttribute("clubHmpgNm", clubHmpgNm);

	// 동아리 clubHmpgId(동아리아이디)
	request.setAttribute("clubHmpgId", clubHmpgId);

	// 비회원접속여부 
	request.setAttribute("clubAccesAt", clubAccesAt);

	// 동아리 clubTmplatId(템플릿아이디)
	request.setAttribute("clubTmplatId", clubTmplatId);
	
	// 동아리 개설일
	request.setAttribute("clubConfmDt", clubConfmDt);
	
	// 동아리 관리지명
	request.setAttribute("clubMberNm", clubMberNm);
	
	// 동아리 clubReprsnt(우리반 급훈)
	request.setAttribute("clubReprsnt", clubReprsnt);
	
	// 동아리 메인이미지 아이디
	request.setAttribute("clubImgId",clubImgId);	
	// 동아리 메인이미지 파일경로
	request.setAttribute("clubImgInfoFilePath",clubImgInfoFilePath);
	// 동아리 메인이미지 파일명
	request.setAttribute("clubImgInfoOrignlFileNm",clubImgInfoOrignlFileNm);
	// 동아리 메인이미지 파일넓이
	request.setAttribute("clubImgInfoFileWidth",clubImgInfoFileWidth);
	// 동아리 메인이미지 파일높이
	request.setAttribute("clubImgInfoFileHeight",clubImgInfoFileHeight);
	
	
	// 동아리 관리자계정유무 판단
	String adminAt = "N";
	// 동아리 관리자
	if(SSmberInfo_apple != null){
		// 동아리 관리자계정유무 판단
		adminAt = "Y";
		request.setAttribute("adminAt", adminAt);
	}
	// 동아리 관리자계정정보
	request.setAttribute("SSmberInfo_apple", SSmberInfo_apple);
	
	
	// 동아리 회원정보 clubAuthorTy(권한타입 : 0-관리자(동아리장), 1-운영자(부동아리장))
	String clubMberClubAuthorTy = "";
	// 동아리 회원정보 mberNm(회원명)
	String clubMberMberNm = "";
	// 동아리 회원정보 clubConfmAt(회원승인여부) 
	String clubMberClubConfmAt = "";
	// 동아리 회원정보
	if(SSchMberInfo != null){
		// 동아리 회원정보 clubAuthorTy(권한타입 : 0-관리자(동아리장), 1-운영자(부동아리장))
		clubMberClubAuthorTy = AddonUtil.nvlEmpty(""+SSchMberInfo.get("clubAuthorTy"));

		// 동아리 회원정보 mberNm(회원명)
		clubMberMberNm = AddonUtil.nvlEmpty(""+SSchMberInfo.get("mberNm"));
		
		// 동아리 clubConfmAt(회원승인여부) 
		clubMberClubConfmAt = AddonUtil.nvlEmpty(""+SSchMberInfo.get("clubConfmAt"));
		
	}
	// 동아리회원정보
	request.setAttribute("SSchMberInfo", SSchMberInfo);
	// 동아리 회원정보 clubAuthorTy(권한타입 : 0-관리자(동아리장), 1-운영자(부동아리장))
	request.setAttribute("clubMberClubAuthorTy", clubMberClubAuthorTy);
	// 동아리 회원정보 mberNm(회원명)
	request.setAttribute("clubMberMberNm", clubMberMberNm);
	// 동아리 회원정보 clubConfmAt(회원승인여부) 
	request.setAttribute("clubMberClubConfmAt", clubMberClubConfmAt);
	
	// 서버정보
	String serverName = AddonUtil.nvlEmpty((String)request.getServerName());
	// 실서버/테스트서버 체크
	String realServerAt = "Y";
	// 개발시 주석처리
	if(serverName.startsWith("localhost") || serverName.startsWith("192.") || serverName.startsWith("1.222.57.68")){
		realServerAt = "N";
	} 
	
	// 로그인링크정보
	String loginLinkUrl = "/sso/business.jsp";
	//String loginLinkUrl = "/"+reqSysId+"/sso/business.do";
	// 로그아웃링크정보
	String logoutLinkUrl = "/sso/logout.jsp";
	//String logoutLinkUrl = "/"+reqSysId+"/sso/logout.do";
	
	// 로그인정보
	Map memInfo = SystemSchSessionInfo.getSessionUserInfo(request, reqSysId);
	String clubAccesAtMsg = "회원만 이용가능합니다.\\n통합로그인 인증후 이용해 주시기 바랍니다.";
	// 테스트서버용 체크
	if(realServerAt.equals("N")){
		loginLinkUrl = "/"+reqSysId+"/lo/login/loginPage.do";
		logoutLinkUrl = "/"+reqSysId+"/lo/login/logout.do";
		clubAccesAtMsg = "회원만 이용가능합니다.\\n로그인 인증후 이용해 주시기 바랍니다.";
		//clubAccesAtMsg = "회원만 이용가능합니다.";
	}
	// 비로그인시 비회원접속여부가 비허용일 경우 접근차단
	boolean authChk = true;
	if(clubAccesAt.equals("N") && memInfo == null && adminAt.equals("N")){
		authChk = false;
		out.println("<script>alert('"+clubAccesAtMsg+"');location.href='"+loginLinkUrl+"';</script>");
	}
	//비회원 접속 시 마크업 출력 제한을 위한 체크값
	request.setAttribute("authChk",authChk);
	// 로그인링크정보
	request.setAttribute("loginLinkUrl",loginLinkUrl);
	// 로그아웃링크정보
	request.setAttribute("logoutLinkUrl",logoutLinkUrl);
	// 로그인정보
	request.setAttribute("memInfo",memInfo);	
	// 서버정보
	request.setAttribute("serverName",serverName);	
	
	// 메인화면정보-로그인내용표기1
	request.setAttribute("mainViewLogin1","동아리회원");
	// 메인화면정보-로그인내용표기2
	request.setAttribute("mainViewLogin2","로그인정보");
	
	// URL정보
	request.setAttribute("urlStatus",urlStatus);
	
	// 본인인증체크
	String certiInfo = "Y";
	if(memInfo != null && !memInfo.isEmpty()){
		certiInfo = AddonUtil.nvlEmpty(""+memInfo.get("result"),"N");
		if(certiInfo.equals("CERTI/IPIN") || certiInfo.equals("CERTI/PHONE")){
			certiInfo = "N";
		}
	}
	request.setAttribute("certiInfo",certiInfo);
	
%>
		<%=getherType%>
		<meta name="format-detection" content="telephone=no, address=no, email=no" />
		<meta content="text/html; charset=UTF-8; X-Content-Type-Options=nosniff" http-equiv="Content-Type" />
		<meta property="og:type" content="website"/>
		<meta property="og:title" content="경상남도 학교통합홈페이지"/>
		<meta property="og:url" content="http://www.cne.go.kr"/>
		<meta property="og:description" content="<%=clubTitle%>홈페이지입니다."/>
		<c:if test="${!fn:endsWith(actionURL,'/main.do')}">
		<c:choose>
			<c:when test="${fn:startsWith(actionURL,'/cne/') && (bbsInfo.bbsId eq '10000183' || RQnttInfo.bbsId eq '10000183')}">
				<link href="/css/sch/web/common/print_ntt.css" rel="stylesheet" type="text/css" media="print"/>
			</c:when>
			<c:otherwise>
				<link href="/css/sch/web/common/print.css" rel="stylesheet" type="text/css" media="print"/>
			</c:otherwise>	
		</c:choose>
		</c:if>
		<c:choose>
			<%-- 로그인 --%>
			<c:when test="${!empty memInfo}">
			</c:when>
			<%-- 비로그인 --%>
			<c:otherwise>
			</c:otherwise>
		</c:choose>
