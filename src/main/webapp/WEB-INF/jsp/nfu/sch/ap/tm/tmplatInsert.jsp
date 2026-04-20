<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<h4 class="tit1">템플릿 추가</h4>
<form name="insForm" id="insForm">
	<table class="basic_tb">
		<colgroup>
			<col style="width: 20%;">
			<col style="width: 80%;">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row">템플릿명</th>
				<td><input type="text" name="tmplatNm" class="input_w90" value="<c:out value="${tmplatMap.tmplatNm }" />"></td>
			</tr>
			<tr>
				<th scope="row">템플릿 종류</th>
				<td>
					<select name="tmplatTy">
					<c:forEach var="tmpTy" items="${tmplatTyList }" varStatus="status">
						<option value="${tmpTy.cmmnDetailCode }">${tmpTy.cmmnDetailCodeNm }</option>
					</c:forEach>
					</select>
				</td>
			</tr>
			<tr>
				<th scope="row">템플릿 그룹</th>
				<td>
					<select name="tmplatGroup">
					<c:forEach var="tmpGroup" items="${tmplatGroupList }" varStatus="status">
						<option value="${tmpGroup.cmmnDetailCode }">${tmpGroup.cmmnDetailCodeNm }</option>
					</c:forEach>
					</select>
				</td>
			</tr>
			<tr>
				<th scope="row">템플릿 사용여부</th>
				<td>
					<select name="tmplatUseAt">
						<option value="Y" >사용중</option>
						<option value="N" >미사용</option>
					</select>
				</td>
			</tr>
			<tr>
				<th scope="row">템플릿 메뉴아이디</th>
				<td><input type="text" name="tmplatMenuId" class="input_w90" maxlength="5" value="00002"></td>
			</tr>
			<tr>
				<th scope="row">템플릿 설명</th>
				<td><input type="text" name="tmplatDc" class="input_w90" value=""></td>
			</tr>
		</tbody>
	</table>
	<div class="ar mgt10">
		<a href="javascript:" class="btn btn_yellow doInsert" title="등록">등록</a>
        <a href="javascript:" class="btn btn_dark listBtn" title="취소">취소</a>
    </div>  
</form>

<script type="text/javascript">
<%-- 리스트페이지--%>
$(".listBtn").click(function(){
	location.href ="/apple/tm/tmplat/selectTmplatList.do";
})
<%-- 등록 --%>
$(".doInsert").click(function(){
	if($("input[name=tmplatNm]").valueEmpty()){
		alert("템플릿명을 입력하세요.");
		$("input[name=tmplatNm]").focus();
		return;
	}
	
	if(!confirm("등록하시겠습니까?")){
		return;
	} else {
		
		var dataList = $("#insForm").serialize();
		$.ajax({
			type : "POST",
			url : "/apple/tm/tmplat/insertTmplatInfo.do",
			data : dataList,
			success : function(result){
				if(result == "Y"){
					alert("등록이 완료되었습니다.");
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
</script>