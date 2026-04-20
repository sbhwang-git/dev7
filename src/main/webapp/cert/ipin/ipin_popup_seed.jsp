<%@ page  contentType = "text/html;charset=ksc5601"%>
<%
	response.setHeader("Cache-Control","no-cache");     
	response.setHeader("Pragma","no-cache");
%>
<%
	String param = "";
	String retInfo    = request.getParameter("retInfo").trim();
	param= "?retInfo="+retInfo;
%>
<%
    String safeParam = java.net.URLEncoder.encode(param, "UTF-8");
%>
<html>
<head>
<script language="JavaScript">
	function end() {
		var param = "<%= safeParam %>";
		window.opener.location.href = 'http://.../ipin_result_seed.jsp?' + param;
		self.close();
	}
</script>
</head>
<body onload="javascript:end()">
</body>
</html>