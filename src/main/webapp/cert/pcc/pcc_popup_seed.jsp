<%@page import="org.apache.commons.lang3.StringUtils"%>
<%@page import="com.sci.v2.pcc.secu.SciSecuManager"%>
<%@page contentType="text/html;charset=utf-8"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
	response.setHeader("Cache-Control","no-cache");     
	response.setHeader("Pragma","no-cache");

	String name			= "";                                                               //성명
	String sex			= "";																//성별
	String birYMD		= "";																//생년월일
	String fgnGbn		= "";																//내외국인 구분값
	
    String di			= "";																//DI
    String ci1			= "";																//CI
    String ci2			= "";																//CI
    String civersion    = "";                                                               //CI Version
    
    String reqNum		= "";                                                               // 본인확인 요청번호
    String result		= "";                                                               // 본인확인결과 (Y/N)
    String certDate		= "";                                                               // 검증시간
    String certGb		= "";                                                               // 인증수단
	String cellNo		= "";																// 핸드폰 번호
	String cellCorp		= "";																// 이동통신사
	String addVar		= "";
	
	//복화화용 변수
	String encPara		= "";
	String encMsg		= "";
	String msgChk       = "N"; 
	
	String retUrl = request.getParameter("retUrl");
	String cookiereqNum = (String) session.getAttribute("PCC_REQUEST_NUM");
%>
<%
	// Parameter 수신 --------------------------------------------------------------------
	String retInfo = request.getParameter("retInfo").trim();
	
	// 1. 암호화 모듈 (jar) Loading
	SciSecuManager sciSecuMg = new SciSecuManager();
	//쿠키에서 생성한 값을 Key로 생성 한다.
	retInfo  = sciSecuMg.getDec(retInfo, cookiereqNum);

	// 2.1차 파싱---------------------------------------------------------------
	String[] aRetInfo1 = retInfo.split("\\^");

	encPara  = aRetInfo1[0];         //암호화된 통합 파라미터
	encMsg   = aRetInfo1[1];    //암호화된 통합 파라미터의 Hash값
	
	String  encMsg2   = sciSecuMg.getMsg(encPara);
	// 3.위/변조 검증 ---------------------------------------------------------------
	if(encMsg2.equals(encMsg)){
	    msgChk="Y";
	}

	if(msgChk.equals("N")){
		String message = "비정상적인 접근입니다.!!";
%>
	    <script language=javascript>
        alert('<%=message %>');
	    </script>
<%
		return;
	}
    // 복호화 및 위/변조 검증 ---------------------------------------------------------------
	retInfo  = sciSecuMg.getDec(encPara, cookiereqNum);

    String[] aRetInfo = retInfo.split("\\^");
	
    name		= aRetInfo[0];
	birYMD		= aRetInfo[1];
    sex			= aRetInfo[2];        
    fgnGbn		= aRetInfo[3];
    di			= aRetInfo[4];
    ci1			= aRetInfo[5];
    ci2			= aRetInfo[6];
    civersion	= aRetInfo[7];
    reqNum		= aRetInfo[8];
    result		= aRetInfo[9];
    certGb		= aRetInfo[10];
	cellNo		= aRetInfo[11];
	cellCorp	= aRetInfo[12];
    certDate	= aRetInfo[13];
	addVar		= aRetInfo[14];
%>
<html>
<head>

<script type="text/javascript">
	alert("<%=retUrl %> + <%=cookiereqNum %>");
</script>

<script type="text/javascript">
function end() {
	document.form.submit();
	self.close();
}
</script>
</head>
<body onload="javascript:end()">
	<form name="form" action="${fn:escapeXml(retUrl)}" method="post">
		<input type="hidden" name="GPIN_REAL_NAME" value="<%=name %>" />	
		<input type="hidden" name="GPIN_DUP_INFO" value="<%=di %>" />	
		<input type="hidden" name="GPIN_BIRTHDATE" value="<%=birYMD %>" />	
	</form>
</body>
</html>