<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<head>
<meta charset="UTF-8">
<title>게시 설정 기간</title>
<script type="text/javascript" src="/js/sch/co/na/ntcePdEstbs.js"></script>
<script type="text/javascript" src="/js/sch/calendar.js"></script>
<script type="text/javascript">
(function() {
	'use strict';
	try {
		var ntcePdEstbsAt = '<c:out value="${RQbbsInfo.ntcePdEstbsAt}"/>';
		var isView = false;
		switch (ntcePdEstbsAt) {
			case "Y":
				isView = true;
				break; 
		}
		var isInfo = '<c:out value="${param.is_info}"/>';
		$(function() {
			try {
				ntcePdEstbs.setView(isView);
				switch (isView) {
					case true:
						const nttBgndeEl = document.getElementById("_nttBgnde");
						const nttEnddeEl = document.getElementById("_nttEndde");
						
						nttBgndeEl.appendChild(document.createTextNode('${fn:escapeXml(empty tempNttInfo ? RQnttInfo.ntceBgnde : tempNttInfo.ntceBgnde)}'));
						nttEnddeEl.appendChild(document.createTextNode('${fn:escapeXml(empty tempNttInfo ? RQnttInfo.ntceEndde : tempNttInfo.ntceEndde)}'));
						
						// 빈 값이면 오늘 날짜로 세팅
						const todayStr = calendar.toString(new Date());

						if (!nttBgndeEl.innerText.trim()) {
						    nttBgndeEl.innerText = todayStr;
						}
						if (!nttEnddeEl.innerText.trim()) {
						    nttEnddeEl.innerText = todayStr;
						}

						var ntceBgnde = new Date(nttBgndeEl.innerText);
						var ntceEndde = new Date(nttEnddeEl.innerText);
						
						var ntceBgndt = calendar.toString(ntceBgnde);
						var ntceEndde = calendar.toString(ntceEndde);
//20260210				$('[name="ntce_bgnde"]').attr("value", ntceBgndt);
//공백요청				$('[name="ntce_endde"]').attr("value", ntceEndde);
						calendar.addCalendar(".calendar");
						break;
				}
				ntcePdEstbs.loadInfo(isInfo);
			} catch ($e) {
				alert("관리자에게 문의해주세요");
			}
		});
	} catch (e) {
		alert("관리자에게 문의해주세요");
	}
} () );
<c:if test="${ctx eq 'school' }">
$(function(){
	//정규식(날짜)확인하기
		const dateCheck = (/^\d{4}\/(0[1-9]|1[012])\/(0[1-9]|[12][0-9]|3[01])$/); 
		
		$('#ntce_bgnde').change(function(){
			if (!dateCheck.test( $('#ntce_bgnde').val()) ){
				alert('게시시작일을 \'YYYY-MM-DD\'형식에 맞게 입력해주세요.');
				$('#ntce_bgnde').val('');
				return false;
			}
		})
		
		$('#ntce_endde').change(function(){
			if (!dateCheck.test( $('#ntce_endde').val()) ){
				alert('게시종료일을 \'YYYY-MM-DD\'형식에 맞게 입력해주세요.');
				$('#ntce_endde').val('');
				return false;
			}
		})
	});
</c:if>
</script>
</head>
<tr id="ntcePdEstbsAt">
	<th scope="row">게시 설정 기간</th>
	<td colspan="9">
		<span class="btn_st">
			<span id="ntcePd">
				<span>
				<label for="ntce_bgnde">게시시작기간<c:if test="${ctx eq 'school' }">(YYYY/MM/DD)</c:if></label>
					<input type="text" <c:if test="${ctx ne 'school' }">readonly="readonly"</c:if> <c:if test="${ctx eq 'school' }">title="게시시작일을 연/월/일(예시. 2000/01/01) 형태로 입력해주세요"</c:if>class="calendar" name="ntce_bgnde" id="ntce_bgnde"></input>
					
<!-- 					<input type="text" readonly="readonly" class="calendar" name="ntce_bgnde" id="ntce_bgnde"></input> -->
				</span>
				~
				<span>
				<label for="ntce_endde">게시종료기간<c:if test="${ctx eq 'school' }">(YYYY/MM/DD)</c:if></label>
					<input type="text" <c:if test="${ctx ne 'school' }">readonly="readonly"</c:if> <c:if test="${ctx eq 'school' }">title="게시종료일을 연/월/일(예시. 2000/01/01) 형태로 입력해주세요"</c:if>class="calendar" name="ntce_endde" id="ntce_endde"></input>
<!-- 					<input type="text" readonly="readonly" class="calendar" name="ntce_endde" id="ntce_endde"></input> -->
				</span>
			</span>
			<a href="javascript:void(0);" class="blue" onclick="ntcePdEstbs.resetPd();" >기간 지우기</a>
		</span>
	</td>
</tr>

<div style="display: none;" id="_nttBgnde"></div>
<div style="display: none;" id="_nttEndde"></div>
