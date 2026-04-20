<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<h4 class="tit1">템플릿 수정</h4>
<form name="uptForm" id="uptForm">
	<input type="hidden" name="tmplatId" value="<c:out value="${tmplatMap.tmplatId }"/>" >
	<table class="basic_tb">
		<colgroup>
			<col style="width: 20%;">
			<col style="width: 80%;">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row">템플릿아이디</th>
				<td><c:out value="${tmplatMap.tmplatId }" /></td>
			</tr>
			<tr>
				<th scope="row">템플릿명</th>
				<td><input type="text" name="tmplatNm" class="input_w90" value="<c:out value="${tmplatMap.tmplatNm }" />"></td>
			</tr>
			<tr>
				<th scope="row">템플릿 종류</th>
				<td>
					<select name="tmplatTy">
					<c:forEach var="tmpTy" items="${tmplatTyList }" varStatus="status">
						<option value="${tmpTy.cmmnDetailCode }" <c:if test="${tmplatMap.tmplatTy eq tmpTy.cmmnDetailCode }">selected</c:if>>${tmpTy.cmmnDetailCodeNm }</option>
					</c:forEach>
					</select>
				</td>
			</tr>
			<tr>
				<th scope="row">템플릿 그룹</th>
				<td>
					<select name="tmplatGroup">
					<c:forEach var="tmpGroup" items="${tmplatGroupList }" varStatus="status">
						<option value="${tmpGroup.cmmnDetailCode }" <c:if test="${tmplatMap.tmplatGroup eq tmpGroup.cmmnDetailCode }">selected</c:if>>${tmpGroup.cmmnDetailCodeNm }</option>
					</c:forEach>
					</select>
				</td>
			</tr>
			<tr>
				<th scope="row">템플릿 사용여부</th>
				<td>
					<select name="tmplatUseAt">
						<option value="Y" <c:if test="${tmplatMap.tmplatUseAt eq 'Y' }">selected</c:if>>사용중</option>
						<option value="N" <c:if test="${tmplatMap.tmplatUseAt eq 'N' }">selected</c:if>>미사용</option>
					</select>
				</td>
			</tr>
			<tr>
				<th scope="row">템플릿 메뉴아이디</th>
				<td><input type="text" name="tmplatMenuId" class="input_w90" maxlength="5" value="<c:out value="${tmplatMap.tmplatMenuId }" />"></td>
			</tr>
			<tr>
				<th scope="row">사용중 시스템</th>
				<td><c:out value="${tmplatMap.tmplatUseCo }" />건</td>
			</tr>
			<tr>
				<th scope="row">템플릿 설명</th>
				<td><input type="text" name="tmplatDc" class="input_w90" value="<c:out value="${tmplatMap.tmplatDc }" />"></td>
			</tr>
		</tbody>
	</table>
	<div class="ar mgt10">
		<a href="javascript:" class="btn btn_yellow doUpdate" title="수정">수정</a>
		<a href="javascript:" class="btn btn_red doDelete" title="삭제">삭제</a>
        <a href="javascript:" class="btn btn_dark listBtn" title="취소">취소</a>
    </div>  
</form>

<script type="text/javascript">
<%-- 리스트페이지--%>
$(".listBtn").click(function(){
	location.href ="/apple/tm/tmplat/selectTmplatList.do";
})
<%-- 수정 --%>
$(".doUpdate").click(function(){
	if($("input[name=tmplatNm]").valueEmpty()){
		alert("템플릿명을 입력하세요.");
		$("input[name=tmplatNm]").focus();
		return;
	}
	
	if(!confirm("수정하시겠습니까?")){
		return;
	} else {
		
		var dataList = $("#uptForm").serialize();
		$.ajax({
			type : "POST",
			url : "/apple/tm/tmplat/updateTmplatInfo.do",
			data : dataList,
			success : function(result){
				if(result == "Y"){
					alert("수정이 완료되었습니다.");
					location.href="/apple/tm/tmplat/selectTmplatList.do";
				} else {
					alert("유효하지 않는 요청입니다.");
				}
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}					
		});
	}
})

<%-- 삭제 --%>
$(".doDelete").click(function(){
	
	if(!confirm("삭제하시겠습니까?")){
		return;
	} else {
		
		var dataList = $("#uptForm").serialize();
		$.ajax({
			type : "POST",
			url : "/apple/tm/tmplat/deleteTmplatInfo.do",
			data : dataList,
			success : function(result){
				if(result == "Y"){
					alert("삭제가 완료되었습니다.");
					location.href="/apple/tm/tmplat/selectTmplatList.do";
				} else if(result == "E"){
					alert("사용중인 시스템이 존재하여 삭제가 불가합니다.");
				} else {
					alert("유효하지 않는 요청입니다.");
				}
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}					
		});
	}
})
</script>