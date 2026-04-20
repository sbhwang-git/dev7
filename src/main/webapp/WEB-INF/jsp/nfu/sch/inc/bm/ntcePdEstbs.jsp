<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<head>
<meta charset="UTF-8">
<title>게시기간설정</title>
<script type="text/javascript" src="/js/sch/ap/bm/ntcePdEstbs.js"></script>
<script type="text/javascript" >
(function() {
	'use strict';
	$(function() {
		var ntcePdEstbsAt = '<c:out value="${RSbbsInfo.ntcePdEstbsAt}"/>';
		ntcePdEstbs.loadVal(ntcePdEstbsAt);
		var isView = '<c:out value="${param.is_view}"/>';
		ntcePdEstbs.setView(isView);
	});
} () );
</script>
</head>
<th scope="col">게시기간 설정</th>
<td scope="col">
	<span>
		<input type="radio" name="ntcePdEstbsAt" class="sttemntCk" value="N"></input>미사용
	</span>
	<span style="display:inline-block;width:0.5em;"></span>
	<span>
		<input type="radio" name="ntcePdEstbsAt" class="sttemntCk" value="Y"></input>사용
	</span>
</td>
