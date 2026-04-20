<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page import ="java.util.*,java.text.SimpleDateFormat"%>
<%@ page import ="java.security.SecureRandom"%>
<%
    response.setHeader("Pragma", "no-cache" );
    response.setDateHeader("Expires", 0);
    response.setHeader("Pragma", "no-store");
    response.setHeader("Cache-Control", "no-cache" );
%>
<%
        //날짜 생성
        Calendar today = Calendar.getInstance();
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMddHHmmss");
        String day = sdf.format(today.getTime());

        SecureRandom ran = new SecureRandom();
	    // 랜덤 문자 길이
	    int numLength = 6;
	    String randomStr = "";

        for (int i = 0; i < numLength; i++) {
            //0 ~ 9 랜덤 숫자 생성
            randomStr += ran.nextInt(10);
        }

		//reqNum은 최대 40byte 까지 사용 가능
        String reqNum = day + randomStr;
		String certDate=day;
%>

<%
	
    String id       = "SGEJ001"; //request.getParameter("id");                               // 본인실명확인 회원사 아이디
    String srvNo    = "041004"; //request.getParameter("srvNo");                            // 본인실명확인 서비스번호
    String exVar    = "0000000000000000";                                       // 복호화용 임시필드
    String retUrl   = "32https://helpsc.cne.go.kr/cert/certPcc.jsp"; //request.getParameter("retUrl");                           // 본인실명확인 결과수신 URL
	String certGb	= "H"; //request.getParameter("certGb");                           // 본인실명확인 본인확인 인증수단
	String addVar	= request.getParameter("addVar");                           // 본인실명확인 추가 파라메터

	session.setAttribute("reqNum", reqNum);


	//공공아이핀 정의화
	 String id2       = "GEJ003";
	 //String retUrl2   = "23http://helpsc.cne.go.kr/login/certIpin.jsp";
	 String retUrl2   = "23https://helpsc.cne.go.kr/cert/certIpin.jsp";
	 String srvNo2    = "046003";		

   //01. 암호화 모듈 선언
	com.sci.v2.pcc.secu.SciSecuManager seed  = new com.sci.v2.pcc.secu.SciSecuManager();

	//01. 암호화 모듈 선언(공공아이핀)
	com.sci.v2.ipin.secu.SciSecuManager seed2  = new com.sci.v2.ipin.secu.SciSecuManager();
	
	//02. 1차 암호화
	String encStr = "";
	String reqInfo      = id+"^"+srvNo+"^"+reqNum+"^"+certDate+"^"+certGb+"^"+addVar+"^"+exVar;  // 데이터 암호화
	encStr              = seed.getEncPublic(reqInfo);

	//02. 공공아이핀 2차 암호화
	String encStr2 = "";
	String reqInfo2      = reqNum+"/"+id2+"/"+srvNo2+"/"+exVar;  // 데이터 암호화
	encStr2              = seed2.getEncPublic(reqInfo2);
	
	//03. 위변조 검증 값 생성
	com.sci.v2.pcc.secu.hmac.SciHmac hmac = new com.sci.v2.pcc.secu.hmac.SciHmac();
	String hmacMsg = hmac.HMacEncriptPublic(encStr);
	String hmacMsg2 = hmac.HMacEncriptPublic(encStr2); //공공아이핀

	//03. 2차 암호화
	reqInfo  = seed.getEncPublic(encStr + "^" + hmacMsg + "^" + "0000000000000000");  //2차암호화
	reqInfo2  = seed.getEncPublic(encStr2 + "/" + hmacMsg2 + "/" + "00000000");  //공공아이핀 2차암호화
	
	// 리턴페이지정보
	String target_domainName = (String)request.getParameter("xc");
	session.setAttribute("target_domainName",target_domainName);
	String target_sysId = (String)request.getParameter("cx");
	session.setAttribute("target_sysId",target_sysId);
%>
 	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
		<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
		<link rel="stylesheet" type="text/css" href="/css/sch/ad/cv/default_new.css" />
		<link rel="stylesheet" type="text/css" href="/css/sch/ad/cv/page_view.css" />
		<link rel="stylesheet" type="text/css" href="/css/sch/web/common/schl_con_common.css" />
		<title>본인인증변경 :: 통합로그인</title>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.form.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>

<script language="javascript">

function openPCCWindow(){ 

    var PCC_window = window.open('', 'PCCV3Window', 'width=430, height=560, resizable=1, scrollbars=no, status=0, titlebar=0, toolbar=0, left=300, top=200' );

    if(PCC_window == null){ 
		 alert(" ※ 윈도우 XP SP2 또는 인터넷 익스플로러 7 사용자일 경우에는 \n    화면 상단에 있는 팝업 차단 알림줄을 클릭하여 팝업을 허용해 주시기 바랍니다. \n\n※ MSN,야후,구글 팝업 차단 툴바가 설치된 경우 팝업허용을 해주시기 바랍니다.");
    }

    document.reqPCCForm.action = 'https://pcc.siren24.com/pcc_V3/jsp/pcc_V3_j10.jsp';
    document.reqPCCForm.target = 'PCCV3Window';
    document.reqPCCForm.submit();

}


function openGIPNWindow(){ 
    var CBA_window = window.open('', 'IPINWindow', 'width=450, height=500, resizable=0, scrollbars=no, status=0, titlebar=0, toolbar=0, left=300, top=200' );

    if(CBA_window == null){ 
		alert(" ※ 윈도우 XP SP2 또는 인터넷 익스플로러 7 사용자일 경우에는 \n    화면 상단에 있는 팝업 차단 알림줄을 클릭하여 팝업을 허용해 주시기 바랍니다. \n\n※ MSN,야후,구글 팝업 차단 툴바가 설치된 경우 팝업허용을 해주시기 바랍니다.");
    }

	document.reqCBAForm.action = 'https://ipin.siren24.com/i-PIN/jsp/ipin_j10.jsp';
    document.reqCBAForm.target = 'IPINWindow';
    document.reqCBAForm.submit();
}


</script>		
	</head>
    <!-- 페이지뷰 -->
    
<form name="reqPCCForm" method="post" action = "" onsubmit="return openPCCWindow()">
    <input type="hidden" name="reqInfo"     value = "<%=reqInfo%>">
    <input type="hidden" name="retUrl"      value = "<%=retUrl%>">
    <input type="hidden" name="verSion"		value = "1">				 <!--모듈 버전정보-->
</form>

<form name="reqCBAForm" method="post" action="">  
	<input type="hidden" name="reqInfo" value = "<%=reqInfo2%>">                 <!--실명확인 회원사 아이디-->
	<input type="hidden" name="retUrl"  value = "<%=retUrl2%>">					<!--실명확인 결과수신 URL-->                                                
    <input type="hidden" name="verSion" value = "1">							<!--모듈 버전정보-->
</form>    
  <div>
      <div class="box_st1"> 경남학교홈페이지는 온라인상에서 익명 사용자로 인한 피해를 방지하기 위해 「정보통신망 이용촉진 및 정보보호 등에 관한 법률 제44조의5(게시판 이용자의 본인확인)」에 따라 <a href="javascript:openGIPNWindow();" title="새 창으로 열림" style="text-decoration:none;color:#555555">본인확인</a> 절차를 거치고 있습니다.</div>
      <div class="usr_certifi">
          <div class="box1">
              <p><img src="/images/sch/ad/ce/img_ipin.gif" alt="아이핀 인증"></p>
              <p><a href="javascript:openGIPNWindow();" title="아이핀(I-PIN) 인증(새창)"><img src="/images/sch/ad/ce/btn_blue.gif" alt="아이핀(I-PIN) 인증(새창)"></a> </p>
              </div>
         
          <div class="">
              <p><img src="/images/sch/ad/ce/img_mobile.gif" alt="휴대폰 인증"></p>
              <p><a href="javascript:openPCCWindow();" title="휴대폰 본인인증(새창.)"><img src="/images/sch/ad/ce/btn_red.gif" alt="휴대폰 본인인증(새창)"></a></p>
          </div>
      </div>
  </div>
  <!-- //페이지뷰 --> 
			
