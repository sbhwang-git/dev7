<%@page language="java" contentType="text/html; charset=euc-kr" pageEncoding="euc-kr"%>
<%@page import="javax.servlet.http.HttpSession, com.bcqre.lib.CQJava, java.util.StringTokenizer"  %>
<%@include file="/NX_TPKIENT/SettingForServer/cqjavaenv.jsp"%>

<%
	HttpSession m_session = request.getSession();
	String SessionID = m_session.getId();
	String p_RequestData = request.getParameter("SignedMsg");
		
	String strAlgID = "";
	String strUserDN = "";
	String strCA = "";
	String strSerialNum = "";
	String strResponseData = "";
	String strSessionKey = "";
	String mber_nm = "";
	
	int nByte = 0;
	int IsError = -1;
	
	if(p_RequestData == null || p_RequestData == "")
	{
		out.println("ERROR: Request data is empty.");
		return;
	}	
	
	IsError = CQJava.CQJInit(gServerServiceIni);
	
	if(IsError != 0)
	{
		out.println("Error Num [" + CQJava.CQJGetErrorNum() + "] : " + CQJava.CQJGetErrorMsg());
		return;
	}
	
	strResponseData = CQJava.CQJSessionResponseWithSignature("", "", gPassword , SessionID , p_RequestData);
		
	if(strResponseData.equals(""))
	{
		out.println("Error Num [" + CQJava.CQJGetErrorNum() + "] : " + CQJava.CQJGetErrorMsg());
		return;
	}
	else
	{
	//	out.println(strResponseData);
	
		nByte = p_RequestData.trim().length();
	
		StringTokenizer st = new StringTokenizer(strResponseData , "|");
		strSessionKey = st.nextToken();
		strAlgID = st.nextToken();
		strUserDN = st.nextToken();
		strCA = st.nextToken();
		strSerialNum = st.nextToken();
		
		if(strUserDN !=null){
			mber_nm = strUserDN.substring(0,strUserDN.indexOf(","));
			mber_nm = mber_nm.substring(0,mber_nm.length()-3);
			mber_nm = mber_nm.substring(6);
		}
			
		m_session.setAttribute("sessionKey", strSessionKey);
		m_session.setAttribute("algID", strAlgID);
	}
	
	
	
	
	
%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
	<head>
		<title>인증결과</title>
		<meta http-equiv="Content-type" content="text/html;charset=utf-8" /> 
	</head>
	<body>
		<script>
			top.parent.document.joinForm.certiKey.value = "<%=strUserDN%>";
			top.parent.document.joinForm.mberNm.value = "<%=mberNm%>";
			top.parent.document.joinForm.submit();
		</script>
	</body>
</html>