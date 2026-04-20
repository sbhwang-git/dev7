<%@page import="java.text.SimpleDateFormat"%>
<%@page import="com.sci.v2.pcc.secu.hmac.SciHmac"%>
<%@page import="com.sci.v2.pcc.secu.SciSecuManager"%>
<%@ page import ="java.util.*"%>
<%@ page import ="java.security.SecureRandom"%>
<%@ page  contentType = "text/html;charset=UTF-8"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
response.setHeader("Pragma", "no-cache" );
response.setDateHeader("Expires", 0);
response.setHeader("Pragma", "no-store");
response.setHeader("Cache-Control", "no-cache" );

/* 본인확인 서비스 */
String realNameIdPcc = "SGEJ001";

//날짜 생성
Calendar today = Calendar.getInstance();
SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMddHHmmss");
String day = sdf.format(today.getTime());

SecureRandom ran = new SecureRandom();
//랜덤 문자 길이
int numLength = 6;
String randomStr = "";

for (int i = 0; i < numLength; i++) {
    //0 ~ 9 랜덤 숫자 생성
    randomStr += ran.nextInt(10);
}

//reqNum은 최대 40byte 까지 사용 가능
String reqNum = day + randomStr;
String certDate = day;
String srvNo = request.getParameter("pccSrvNo");
String reqInfo = "";

session.setAttribute("PCC_REQUEST_NUM", reqNum);

if (!"".equals(srvNo)) {
	String exVar    = "0000000000000000";				// 복호화용 임시필드
	String certGb	= "H";								// 본인실명확인 본인확인 인증수단
	String addVar	= request.getParameter("addVar");	// 본인실명확인 추가 파라메터
	
	//01. 암호화 모듈 선언
	SciSecuManager seed = new SciSecuManager();
	
	//02. 1차 암호화
	String encStr	= "";
	reqInfo			= realNameIdPcc+"^"+srvNo+"^"+reqNum+"^"+certDate+"^"+certGb+"^"+addVar+"^"+exVar;  // 데이터 암호화
	encStr			= seed.getEncPublic(reqInfo);
	
	//03. 위변조 검증 값 생성
	SciHmac hmac = new SciHmac();
	String hmacMsg = hmac.HMacEncriptPublic(encStr);
	
	//04. 2차 암호화
	reqInfo  = seed.getEncPublic(encStr + "^" + hmacMsg + "^" + "0000000000000000");  //2차암호화
}

String retUrl = request.getParameter("retUrl");
String popupUrl = request.getScheme() + "://";
popupUrl += request.getServerName();
if ( request.getServerPort() != 80 && request.getServerPort() != 443 ) {
	popupUrl += ":" + request.getServerPort();
}
popupUrl += "/cert/pcc/pcc_popup_seed.jsp";
%>
<script type="text/javascript">
var PCC_window;

function openPCCWindow(){
	var thisForm = document.reqPCCForm;
    PCC_window = window.open('', 'PCCV3Window', 'width=430, height=560, resizable=1, scrollbars=no, status=0, titlebar=0, toolbar=0, left=300, top=200' );

    if(PCC_window == null){ 
		 alert(" ※ 윈도우 XP SP2 또는 인터넷 익스플로러 7 사용자일 경우에는 \n    화면 상단에 있는 팝업 차단 알림줄을 클릭하여 팝업을 허용해 주시기 바랍니다. \n\n※ MSN,야후,구글 팝업 차단 툴바가 설치된 경우 팝업허용을 해주시기 바랍니다.");
    }
    
	var temp = thisForm.target;
    thisForm.action = 'https://pcc.siren24.com/pcc_V3/jsp/pcc_V3_j10.jsp';
	thisForm.target = 'PCCV3Window';
	thisForm.submit();
	thisForm.target = temp;
}
</script>
<form name="reqPCCForm" method="post" target="" action="">
	<input type="hidden" name="reqInfo" value="<%=reqInfo %>" />
	<input type="hidden" name="retUrl" value="32${fn:escapeXml(popupUrl)}?retUrl=${fn:escapeXml(retUrl)}" />
</form>