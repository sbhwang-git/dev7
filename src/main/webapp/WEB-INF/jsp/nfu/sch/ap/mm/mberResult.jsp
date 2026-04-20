<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script type="text/javascript">
	var returnType = "${returnType}";
	
	if (returnType == "confmSuccess") {
		alert("승인되었습니다");
		location.href = "/apple/mm/mber/selectMberList.do";
	} else if (returnType == "confmFail") {
		alert("탈퇴처리 되었습니다");
		location.href = "/apple/mm/mber/selectMberList.do";
	} else if (returnType == "deleteSuccess") {
		alert("삭제하였습니다");
		location.href = "/apple/mm/mber/selectMberList.do";
	} else if ("updateSuccess"){
		alert("예약차단정보를 수정하였습니다");
		location.href = "/apple/mm/mber/selectMberList.do";
	}
		
</script>