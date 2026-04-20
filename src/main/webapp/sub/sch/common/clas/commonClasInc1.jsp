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
	
	// 학급홈페이지 clasHmpgId(학급홈페이지아이디)
	String clasHmpgId = AddonUtil.nvlEmpty((String)request.getAttribute("clasHmpgId"));
	
	// 학급홈페이지정보
	Map SSclasHmpgInfo = (Map)session.getAttribute(ssId+"_SSclasHmpgInfo_"+clasHmpgId);
	
	// 학급홈페이지 회원정보
	Map SSchMberInfo = (Map)session.getAttribute(ssId+"_SSchMberInfo_"+clasHmpgId);
	
	// 학급홈페이지 관리자계정정보
	Map SSmberInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
	
	// 학급홈페이지 모바일 알림장 리스트 체크유무
	String bbsExclArim = AddonUtil.nvlEmpty(request.getAttribute("bbsExclArim")+"","N");
	
	// 학급홈페이지정보
	// 학급홈페이지 title(타이틀)
	String clasTitle = "";
	// 학급홈페이지 sysNm(홈페이지명)
	String clasSysNm = "";
	// 학급홈페이지 clasGradeCode(학년코드)
	String clasGradeCode = "";
	// 학급홈페이지 clasGradeNm(학년명)
	String clasGradeNm = "";
	// 학급홈페이지 clasHmpgNm(학급명)
	String clasHmpgNm = "";
	// 학급홈페이지 clasDivNm(학급반구분)
	String clasDivNm = "";
	// 학급홈페이지 clasYear(학급홈페이지연도)
	String clasYear = "";
	// 비회원접속여부 
	String clasAccesAt = "";
	// 학급홈페이지 clasTmplatId(템플릿아이디)
	String clasTmplatId = "";
	// 학급홈페이지 개설일
	String clasConfmDt = "";
	// 학급홈페이지 관리지명
	String clasMberNm = "";
	// 학급홈페이지 clasReprsnt(우리반 급훈)
	String clasReprsnt = "";
	// 학급홈페이지 메인이미지 아이디
	String clasImgId = "";
	// 학급홈페이지 메인이미지 정보
	Map clasImgInfo = null;
	// 학급홈페이지 메인이미지 파일경로
	String clasImgInfoFilePath = "";
	// 학급홈페이지 메인이미지 파일명
	String clasImgInfoOrignlFileNm = "";
	// 학급홈페이지 메인이미지 파일넓이
	String clasImgInfoFileWidth = "";
	// 학급홈페이지 메인이미지 파일높이
	String clasImgInfoFileHeight = "";
	
	if(SSclasHmpgInfo != null){
		// 학급홈페이지 sysNm(홈페이지명)
		clasSysNm = AddonUtil.nvlEmpty(""+SSclasHmpgInfo.get("sysNm"));
		
		if(clasSysNm.indexOf("_")>0){
			clasSysNm = clasSysNm.substring(clasSysNm.indexOf("_")+1,clasSysNm.length());
		}
		String clasGroupClass = "";
		// 학급홈페이지 clasGradeNm(학년명)
		// 학급홈페이지 clasGradeCode(학년코드)
		clasGradeCode = AddonUtil.nvlEmpty(""+SSclasHmpgInfo.get("clasGradeCode"));
		clasGroupClass =AddonUtil.nvlEmpty(""+SSclasHmpgInfo.get("clasGroupClass"));
		if(clasGradeCode.length() > 0){
			if (clasGradeCode.contains("c")) {
								if(clasGradeCode.indexOf("00")>-1){
									clasGradeNm = clasGradeCode.replace("00","유치원");
			    		 			clasGradeNm = clasGradeNm.replace("c",",");
			    		 		}
			    		 		if(clasGradeCode.indexOf("07")>-1){
			    		 			clasGradeNm = clasGradeCode.replace("07","특수학급");
			    		 			clasGradeNm = clasGradeNm.replace("c",",");
			    		 		}
			    		 		if(clasGradeCode.indexOf("08")>-1){
			    		 			clasGradeNm = clasGradeCode.replace("c08","");
			    		 			clasGradeNm = clasGradeNm.replace("c",",");
			    		 			clasGradeNm = clasGroupClass +" - " + clasGradeNm;
			    		 		}
			    		 		if(clasGradeCode.indexOf("202")>-1){
			    		 			clasGradeNm = clasGradeCode.replace("202c","초등학교 ");
			    		 			clasGradeNm = clasGradeNm.replace("c",",");
			    		 		}
			    		 		if(clasGradeCode.indexOf("203")>-1){
			    		 			clasGradeNm = clasGradeCode.replace("203c","중학교 ");
			    		 			clasGradeNm = clasGradeNm.replace("c",",");
			    		 			
			    		 		}
			    		 		if(clasGradeCode.indexOf("204")>-1){
			    		 			clasGradeNm = clasGradeCode.replace("204c","고등학교 ");
			    		 			clasGradeNm = clasGradeNm.replace("c",",");
			    		 		}
			    		 		if(clasGradeCode.indexOf("205")>-1){
			    		 			clasGradeNm = clasGradeCode.replace("205c","전공과 ");
			    		 			clasGradeNm = clasGradeNm.replace("c",",");
			    		 		}
			    		 		if(clasGradeNm == ""){
			    		 			clasGradeNm = clasGradeCode;
			    		 		}
			    		 		if(!clasGradeCode.equals("c08")){
			    		 		clasGradeNm  = clasGradeNm.replaceAll("0","")+"학년";
			    		 		}
			    		 		clasGradeNm = clasGradeNm.replace("c",",");
				
			} else {

				clasGradeNm = clasGradeCode.substring(1,2)+"학년";	
				
				if(clasGradeCode.equals("201")){
					clasGradeNm = "유치원";
				}else if(clasGradeCode.equals("202")){
					clasGradeNm = "초등학교";
				}else if(clasGradeCode.equals("203")){
					clasGradeNm = "중학교";
				}else if(clasGradeCode.equals("204")){
					clasGradeNm = "고등학교";
				}else if(clasGradeCode.equals("205")){
					clasGradeNm = "전공과";
				}else if(clasGradeNm.equals("0") || clasGradeNm.equals("0학년")){
					clasGradeNm = "유치원";
				} else if (clasGradeNm.equals("7") || clasGradeNm.equals("7학년")) {
					clasGradeNm = "특수학급";
				} else {
					clasGradeNm = clasGradeCode.substring(1,2)+"학년";
				}
			}
			
			
			
		}
		
		// 학급홈페이지 clasHmpgNm(학급명)
		clasHmpgNm = AddonUtil.nvlEmpty(""+SSclasHmpgInfo.get("clasHmpgNm"));
		if(clasHmpgNm.length()>0){
			if(!clasHmpgNm.substring(clasHmpgNm.length()-1,clasHmpgNm.length()).equals("반")){
				clasDivNm = "반";
			}
		}
		clasHmpgNm += clasDivNm;
		
		// 학급홈페이지 title(타이틀)
		if(!clasSysNm.equals("")){
			clasTitle += clasSysNm;
		}
		if(!clasGradeNm.equals("")){
			clasTitle += " "+clasGradeNm;
		}
		if(!clasHmpgNm.equals("")){
			clasTitle += " "+clasHmpgNm;
		}
		
		// 학급홈페이지 clasYear(학급홈페이지연도)
		clasYear = AddonUtil.nvlEmpty(""+SSclasHmpgInfo.get("clasYear"));
		
		// 비회원접속여부 
		clasAccesAt = AddonUtil.nvlEmpty(""+SSclasHmpgInfo.get("clasAccesAt"));
		
		// 학급홈페이지 clasTmplatId(템플릿아이디)
		clasTmplatId = AddonUtil.nvlEmpty(""+SSclasHmpgInfo.get("clasTmplatId"),"00081");
		
		// 학급홈페이지 개설일
		clasConfmDt = AddonUtil.nvlEmpty(""+SSclasHmpgInfo.get("clasConfmDt"));
		
		// 학급홈페이지 관리지명()
		clasMberNm = AddonUtil.nvlEmpty(""+SSclasHmpgInfo.get("mberNm"));
		
		// 학급홈페이지 clasReprsnt(우리반 급훈)
		clasReprsnt = AddonUtil.clean(AddonUtil.nvlEmpty(""+SSclasHmpgInfo.get("clasReprsnt")));
		
		// 학급홈페이지 메인이미지 아이디
		clasImgId = AddonUtil.nvlEmpty(""+SSclasHmpgInfo.get("clasImgId"),"N");
		
		// 학급홈페이지 메인이미지 정보가 존재(메인이미지 아이디,실제파일정보)하고 해당파일이 존재할 경우에만 파일정보 전송
		clasImgInfo = (Map)SSclasHmpgInfo.get("clasImgInfo");
		if(clasTmplatId.equals("00083")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00083/main/M_visual.jpg";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "사랑을 실천하는 행복한 우리반";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "364px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "529px";
		}else if(clasTmplatId.equals("00084")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00084/main/084_m_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "바르게 건강하게 지혜롭게 성장하는 우리반 친구들";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "960px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "340px";
		}else if(clasTmplatId.equals("00085")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00085/main/M_visual2.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "또 하나의 따뜻한 공간, 함께하는 우리반 학급카페입니다."
								+"이제 언제 어디서나 여러분의 반 친구를 만나 이야기를 나누고 함께 할 수 있습니다."
								+"모두가 함께하는 즐겁고 행복한 인터넷 공간~ 우리학급 카페입니다.";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "706px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "194px";
		}else if(clasTmplatId.equals("00086")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00086/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "지혜롭고 슬기로운 행복한 어린이";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "980px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "260px";
		}else if(clasTmplatId.equals("00087")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00087/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "꿈과 사랑이 가득한 행복한 우리반";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "444px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "434px";
		}else if(clasTmplatId.equals("00088")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00088/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "따뜻한 마음으로 소통하는 우리반 이야기";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "444px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "434px";
		}else if(clasTmplatId.equals("00089")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00089/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "꿈과 사랑이 가득한 행복한 우리반";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "670px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "334px";
		}else if(clasTmplatId.equals("00090")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00090/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "꿈과 사랑을 가꾸는 행복한 우리반";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "720px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "430px";
		}else if(clasTmplatId.equals("00091")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00091/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "꿈과 사랑이 가득한 행복한 우리반";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "740px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "260px";
		}else if(clasTmplatId.equals("00092")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00092/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "꿈과 사랑이 가득한 행복한 우리반";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "740px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "260px";
		}else if(clasTmplatId.equals("00093")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00093/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "사랑과 꿈이 가득한 행복한 우리반";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "740px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "260px";
		}else if(clasTmplatId.equals("00094")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00094/main/M_visual2.jpg";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "꿈과 사랑이 가득한 행복한 우리반";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "773px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "169px";
		}else if(clasTmplatId.equals("00095")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00095/main/M_visual2.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "또 하나의 따뜻한 공간, 함께하는 우리반 학급홈페이지입니다."
								+"이제 언제 어디서나 여러분의 반 친구를 만나 이야기를 나누고 함께 할 수 있습니다."
								+"모두가 함께하는 즐겁고 행복한 학급홈페이지입니다.";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "703px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "193px";
		}else if(clasTmplatId.equals("00096")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00096/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "즐겁고 신나는 우리반 이야기";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "730px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "260px";
		}else if(clasTmplatId.equals("00097")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00097/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "740px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "249px";
		}else if(clasTmplatId.equals("00098")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00098/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "꿈과 사랑을 가꾸는 행복한 우리반";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "745px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "420px";
		}else if(clasTmplatId.equals("00099")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00099/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "꿈과 사랑이 가득한 행복한 우리반";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "444px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "434px";
		}else if(clasTmplatId.equals("00100")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00100/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "사랑이 넘치고 꿈이 있는 행복한 우리반";
		}else if(clasTmplatId.equals("00131")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00131/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "사랑이 넘치고 꿈이 있는 행복한 우리반";
		}else if(clasTmplatId.equals("00132")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00132/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "지혜롭고 슬기로운 행복한 어린이";
		}else if(clasTmplatId.equals("00133")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00133/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "사랑과 꿈을 키우는 행복한 우리반";
		}else if(clasTmplatId.equals("00134")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00134/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "미래를 꿈꾸고 계획하는 행복한 우리반";
		}else if(clasTmplatId.equals("00135")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00135/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "세계를 품고 미래로 나아가는 사람이 되자";
		}else if(clasTmplatId.equals("00136")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00136/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "사랑이 넘치고 꿈이 있는 행복한 우리반";
		}else if(clasTmplatId.equals("00137")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00137/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "밝은 미래를 꿈꾸는 행복한 우리반";
		}else if(clasTmplatId.equals("00138")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00138/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "꿈을 향해 달려가는 슬기로운 우리반";
		}else if(clasTmplatId.equals("00139")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00139/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "스스로 익히고 바르게 행동하자";
		}else if(clasTmplatId.equals("00140")){
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00140/main/M_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "서로 도우며 함께 성장하는 좋은 우리반";
		}
		// 기타 표준
		else{
			// 학급홈페이지 메인이미지 파일경로
			clasImgInfoFilePath = "/images/sch/co/cv/template/00081/main/081_m_visual.png";
			// 학급홈페이지 메인이미지 파일명
			clasImgInfoOrignlFileNm = "꿈과 사랑이 가득한 행복한 우리반";
			// 학급홈페이지 메인이미지 파일넓이
			clasImgInfoFileWidth = "740px";
			// 학급홈페이지 메인이미지 파일높이
			clasImgInfoFileHeight = "260px";
		}
		if(!clasImgId.equals("") && clasImgInfo != null && !clasImgInfo.equals("N")){
			File target_clasImgInfoFilePath = new File(CommonGlobals.getProperty("Globals.schFileRoot")+clasImgInfo.get("filePath"));
			boolean isExists = target_clasImgInfoFilePath.exists(); 
			if(isExists) { 
				// 학급홈페이지 메인이미지 파일경로
				clasImgInfoFilePath = ""+clasImgInfo.get("filePath");
				// 학급홈페이지 메인이미지 파일명
				clasImgInfoOrignlFileNm = ""+clasImgInfo.get("orignlFileNm");
			}
		}
		
	}
	// 학급홈페이지정보
	request.setAttribute("SSclasHmpgInfo", SSclasHmpgInfo);
	
	// 학급홈페이지 title(타이틀)
	request.setAttribute("clasTitle", clasTitle);
	
	// 학급홈페이지 sysNm(홈페이지명)
	request.setAttribute("clasSysNm", clasSysNm);
	
	// 학급홈페이지 clasGradeNm(학년명)
	request.setAttribute("clasGradeNm", clasGradeNm);
	
	// 학급홈페이지 clasHmpgNm(학급명)
	request.setAttribute("clasHmpgNm", clasHmpgNm);

	// 학급홈페이지 clasHmpgId(학급홈페이지아이디)
	request.setAttribute("clasHmpgId", clasHmpgId);

	// 학급홈페이지 clasYear(학급홈페이지연도)
	request.setAttribute("clasYear", clasYear);
	
	// 비회원접속여부 
	request.setAttribute("clasAccesAt", clasAccesAt);

	// 학급홈페이지 clasTmplatId(템플릿아이디)
	request.setAttribute("clasTmplatId", clasTmplatId);
	
	// 학급홈페이지 개설일
	request.setAttribute("clasConfmDt", clasConfmDt);
	
	// 학급홈페이지 관리지명
	request.setAttribute("clasMberNm", clasMberNm);
	
	// 학급홈페이지 clasReprsnt(우리반 급훈)
	request.setAttribute("clasReprsntmain", clasReprsnt);
	
	// 학급홈페이지 메인이미지 아이디
	request.setAttribute("clasImgId",clasImgId);	
	// 학급홈페이지 메인이미지 파일경로
	request.setAttribute("clasImgInfoFilePath",clasImgInfoFilePath);
	// 학급홈페이지 메인이미지 파일명
	request.setAttribute("clasImgInfoOrignlFileNm",clasImgInfoOrignlFileNm);
	// 학급홈페이지 메인이미지 파일넓이
	request.setAttribute("clasImgInfoFileWidth",clasImgInfoFileWidth);
	// 학급홈페이지 메인이미지 파일높이
	request.setAttribute("clasImgInfoFileHeight",clasImgInfoFileHeight);
	
	// 학급홈페이지 관리자계정유무 판단
	String adminAt = "N";
	// 학급홈페이지 관리자
	if(SSmberInfo_apple != null){
		// 학급홈페이지 관리자계정유무 판단
		adminAt = "Y";
		request.setAttribute("adminAt", adminAt);
	}
	// 학급홈페이지 관리자계정정보
	request.setAttribute("SSmberInfo_apple", SSmberInfo_apple);
	
	
	// 학급홈페이지 회원정보 clasAuthorTy(권한타입 : 0-관리자(담임교사), 1-운영자(부담임교사))
	String clasMberClasAuthorTy = "";
	// 학급홈페이지 회원정보 mberNm(회원명)
	String clasMberMberNm = "";
	// 학급홈페이지 회원정보 clasConfmAt(회원승인여부) 
	String clasMberClasConfmAt = "";
	// 학급홈페이지 회원정보
	if(SSchMberInfo != null){
		// 학급홈페이지 회원정보 clasAuthorTy(권한타입 : 0-관리자(담임교사), 1-운영자(부담임교사))
		clasMberClasAuthorTy = AddonUtil.nvlEmpty(""+SSchMberInfo.get("clasAuthorTy"));

		// 학급홈페이지 회원정보 mberNm(회원명)
		clasMberMberNm = AddonUtil.nvlEmpty(""+SSchMberInfo.get("mberNm"));
		
		// 학급홈페이지 clasConfmAt(회원승인여부) 
		clasMberClasConfmAt = AddonUtil.nvlEmpty(""+SSchMberInfo.get("clasConfmAt"));
		
	}
	// 학급홈페이지회원정보
	request.setAttribute("SSchMberInfo", SSchMberInfo);
	// 학급홈페이지 회원정보 clasAuthorTy(권한타입 : 0-관리자(담임교사), 1-운영자(부담임교사))
	request.setAttribute("clasMberClasAuthorTy", clasMberClasAuthorTy);
	// 학급홈페이지 회원정보 mberNm(회원명)
	request.setAttribute("clasMberMberNm", clasMberMberNm);
	// 학급홈페이지 회원정보 clasConfmAt(회원승인여부) 
	request.setAttribute("clasMberClasConfmAt", clasMberClasConfmAt);
	
	// 서버정보
	String serverName = AddonUtil.nvlEmpty((String)request.getServerName());
	// 실서버/테스트서버 체크
	String realServerAt = "Y";
	// 개발시 주석처리
	if(serverName.startsWith("localhost") || serverName.startsWith("192.")){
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
	String clasAccesAtMsg = "회원만 이용가능합니다.\\n통합로그인 인증후 이용해 주시기 바랍니다.";
	//String clasAccesAtMsg = "회원만 이용가능합니다.";
	// 테스트서버용 체크
	if(realServerAt.equals("N") && !bbsExclArim.equals("Y")){
		loginLinkUrl = "/"+reqSysId+"/lo/login/loginPage.do";
		logoutLinkUrl = "/"+reqSysId+"/lo/login/logout.do";
		clasAccesAtMsg = "회원만 이용가능합니다.\\n로그인 인증후 이용해 주시기 바랍니다.";
		//clasAccesAtMsg = "회원만 이용가능합니다.";
	}
// 	----
// 본인인증체크
	String certiInfo = "Y";
	if(memInfo != null && !memInfo.isEmpty()){
		certiInfo = AddonUtil.nvlEmpty(""+memInfo.get("result"),"N");
		if(certiInfo.equals("CERTI/IPIN") || certiInfo.equals("CERTI/PHONE")){
			certiInfo = "N";
		}
	}
	request.setAttribute("certiInfo",certiInfo);
	boolean authChk = true;
	//학교 체크만
	if((clasAccesAt.equals("N") && adminAt.equals("N")) && !bbsExclArim.equals("Y") ){
		if(memInfo == null){
			authChk = false;
			out.println("<script>alert('"+clasAccesAtMsg+"');location.href='"+loginLinkUrl+"';</script>");
		}else{
			String joinInfo = AddonUtil.nvlEmpty(memInfo.get("joinInfo")+"");
			if(!joinInfo.equals("") && !joinInfo.equals("Y")){
				if(joinInfo.equals("H")){
					clasAccesAtMsg = "해당 학교회원가입승인 대기중입니다.";
					authChk = false;
					out.println("<script>alert('"+clasAccesAtMsg+"');window.close();</script>");
				}else{
					clasAccesAtMsg = "학교회원만 이용가능합니다.\\n회원가입후 이용해 주시기 바랍니다.";
					authChk = false;
					if(!certiInfo.equals("N")){
						loginLinkUrl = "/"+reqSysId+"/sb/sbscrb/insertSbscrbInfo02.do";
						out.println("<script>alert('"+clasAccesAtMsg+"');location.href='"+loginLinkUrl+"';</script>");
					}else{
						loginLinkUrl = "/sso/business.do";
						out.println("<script>alert('"+clasAccesAtMsg+"');location.href='"+loginLinkUrl+"';</script>");
					}
				}
			}
		}
	}
	request.setAttribute("authChk",authChk);
	// 비로그인시 비회원접속여부가 비허용일 경우 접근차단
/* 	if(clasAccesAt.equals("N") && memInfo == null && adminAt.equals("N")){
		out.println("<script>alert('"+clasAccesAtMsg+"');location.href='"+loginLinkUrl+"';</script>");
		//out.println("<script>alert('"+clasAccesAtMsg+"');</script>");
	} */
	// 로그인링크정보
	request.setAttribute("loginLinkUrl",loginLinkUrl);
	// 로그아웃링크정보
	request.setAttribute("logoutLinkUrl",logoutLinkUrl);
	// 로그인정보
	request.setAttribute("memInfo",memInfo);	
	// 서버정보
	request.setAttribute("serverName",serverName);	
	
	// 메인화면정보-로그인내용표기1
	request.setAttribute("mainViewLogin1","학급회원");
	// 메인화면정보-로그인내용표기2
	request.setAttribute("mainViewLogin2","로그인정보");
	
	// URL정보
	request.setAttribute("urlStatus",urlStatus);
	
	
	
%>
		<%=getherType%>
		<meta name="format-detection" content="telephone=no, address=no, email=no" />
		<meta content="text/html; charset=UTF-8; X-Content-Type-Options=nosniff" http-equiv="Content-Type" />
		<meta property="og:type" content="website"/>
		<meta property="og:title" content="경상남도 학교통합홈페이지"/>
		<meta property="og:url" content="http://www.cne.go.kr"/>
		<%-- 
		<meta property="og:image" content="http://www.cne.go.kr/images/sch/web/common/ico/kakao.png"/> 
		--%>
		<meta property="og:description" content="<%=clasTitle%>홈페이지입니다."/>
		<%--
		<link rel="apple-touch-icon" sizes="57x57" href="/images/sch/web/common/ico/apple-icon-57x57.png">
		<link rel="apple-touch-icon" sizes="60x60" href="/images/sch/web/common/ico/apple-icon-60x60.png">
		<link rel="apple-touch-icon" sizes="72x72" href="/images/sch/web/common/ico/apple-icon-72x72.png">
		<link rel="apple-touch-icon" sizes="76x76" href="/images/sch/web/common/ico/apple-icon-76x76.png">
		<link rel="apple-touch-icon" sizes="114x114" href="/images/sch/web/common/ico/apple-icon-114x114.png">
		<link rel="apple-touch-icon" sizes="120x120" href="/images/sch/web/common/ico/apple-icon-120x120.png">
		<link rel="apple-touch-icon" sizes="144x144" href="/images/sch/web/common/ico/apple-icon-144x144.png">
		<link rel="apple-touch-icon" sizes="152x152" href="/images/sch/web/common/ico/apple-icon-152x152.png">
		<link rel="apple-touch-icon" sizes="180x180" href="/images/sch/web/common/ico/apple-icon-180x180.png">
		<link rel="icon" type="image/png" sizes="192x192" href="/images/sch/web/common/ico/android-icon-192x192.png">
		<link rel="icon" type="image/png" sizes="32x32" href="/images/sch/web/common/ico/favicon-32x32.png">
		<link rel="icon" type="image/png" sizes="96x96" href="/images/sch/web/common/ico/favicon-96x96.png">
		<link rel="icon" type="image/png" sizes="16x16" href="/images/sch/web/common/ico/favicon-16x16.png">
		<meta name="msapplication-TileColor" content="#ffffff">
		<meta name="msapplication-TileImage" content="/images/sch/web/common/ico/ms-icon-144x144.png">
		<meta name="theme-color" content="#ffffff">
		--%>
		<%-- 서브도메인을 통일하여 단일로 사용할 경우 --%>
		<%--<c:import url="/sub/sch/common/commonIncOneDomain.jsp"/>--%>
		<%-- 서브도메인을 다중으로 사용할 경우 --%>
		<%--<c:import url="/sub/sch/common/commonIncMultiDomain.jsp"/>--%>
		
		<%-- 학급홈페이지 경남e학습터/시간표/투표 예외처리 --%>
		<c:if test = "${ctx eq 'sample2' || ctx eq 'yangsan-k' || ctx eq 'obong-k'}">
		<% 	request.setAttribute("eduNet","N");%>
		</c:if>
		<c:if test = "${ctx eq 'sample2' || ctx eq 'yangsan-k' || ctx eq 'obong-k'}">
		<% 	request.setAttribute("schdul","N");%>
		</c:if>
		<c:if test = "${ctx eq 'juchon-p'}">
		<% 	request.setAttribute("survay","N");%>
		</c:if>
		
		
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
	