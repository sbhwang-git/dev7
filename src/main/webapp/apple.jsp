<%@page contentType="text/html; charset=UTF-8"%>

<!doctype html>
<html lang="ko">
	<head>
		<meta charset="UTF-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1.0" />
		<title>Klic Web Builder</title>
	</head>
	
	<body>
		<script>
			const port = window.location.port;
			const backendUrl = window.location.protocol + "//" 
			    + window.location.hostname 
			    + ((port === "" || port === "80" || port === "443") ? "" : ":" + port);
			
			<%--
				[window.pathSe]
				* 학교: sch
				* 행정: org
				각자에 맞는 템플릿만 보이도록 처리 
			 --%>
			window.pathSe = 'sch';
			   window.sysId = '${returnSysId}';
			window.backendUrl = backendUrl;
			
			(function() {
				<%-- 서버에서 내려준 기본값 (editor) --%>
			       const type = "${type}";
			       const hash = window.location.hash;
			
			       if (!hash || hash === "#") {
			       	<%-- hash가 비어있으면 서버에서 내려준 기본값 사용 --%>
			           window.location.hash = "/" + type;
			       } else {
			       	<%-- hash가 이미 있으면 그대로 둠 --%>
			           window.location.hash = hash;
			       }
			   })();
		</script>
	 	<%@ include file=".apple" %>
	
	</body>

</html>
