<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>목록 버튼</title>
<script type="text/javascript">
var incListBtn = {};
// document.ready 
$(function() {
	incListBtn.isCancelAvail = ('true' == '<c:out value="${param.is_cancel_avail}"/>');
	//목록 버튼 처리
	$(".listBtn").each(function() {
		var formName = "<c:out value='${param.form_name}'/>";
		var formAction = "<c:out value='${param.form_action}'/>";
		
		var $this = $(this);
		$this.click(function() {
			switch (confirm("취소하시겠습니까?") ) {
			case true:
				$("#"+formName).attr("action", formAction).submit();
				break;
			default:
				return;
			}
		});
		// 목록 버튼 표시 처리 
		if (!incListBtn.isCancelAvail) {
			$this.hide();
		}
	});
});
</script>
</head>
<body>
	<c:set var="btnName" value="${param.btn_name }" />
	<a href="javascript:void(0);" title="<c:out value="${btnName }"/>" class="btn btn_dark listBtn"><c:out value="${btnName }"/></a>
</body>
</html>