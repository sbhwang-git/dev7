<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<style>
.sysList tr th{text-align:center}
.sysList tbody tr td{text-align:center}
</style>
<form id="psexamInqireForm" name="psexamInqireForm"  method="post">
	<input type="hidden" name="selSysId" id="selSysId" value="<c:out value='${selSysId}'/>"/>
	<input type="hidden" name="psexamInqireSn" id="psexamInqireSn" value=""/>
</form>
		<table class="select_tb sysList">
			<colgroup>
				<col style="width: 10%;">
				<col style="width: 60%;">
				<col style="width: 30%;">
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>시험명</th>
					<th></th>
				</tr>
			</thead>
			<tbody class="select_tb">
				<c:set var="currIdx" value="${psexamList.maxIdx }" />
				<c:forEach var="list" items="${psexamList.list}" varStatus="status">
					<tr>
						<td><c:out value="${status.count}" /></td>
						<td><c:out value="${list.nttSj}" /></td>
						<td>
							<a href="javascript:" onClick="goSel('<c:out value="${list.psexamInqireSn}"/>')" class="btn btn_option_white btn_green">조회</a>
							<a href="javascript:" onClick="update('<c:out value="${list.psexamInqireSn}"/>')" class="btn btn_option_white btn_yellow">수정</a>
							<a href="javascript:" onClick="goDel('${status.count}','${list.nttSj}','<c:out value="${list.psexamInqireSn}"/>' , '<c:out value="${list.sysId}"/>')" class="btn btn_option_white btn_red">삭제</a>
						</td>
					</tr>
					<c:set var="currIdx" value="${currIdx-1 }" />
				</c:forEach>
			</tbody>
		</table>
		<div class="btn_st ar mgt20">
			<a href="javascript:" onClick="goWrite('<c:out value="${selSysId}"/>');" title="신규 등록" class="blue" id="btnInt">신규 등록</a>
			<c:if test="${adminAt eq 'Y' }">
			<a title="시스템 목록" href="/apple/ad/selectClPsexamInqireSysList.do" id="goSysList" >시스템 목록</a>
			</c:if>
		</div>

<!-- 페이징 -->
<c:out value="${psexamList.pageTag }" escapeXml="false" />
<!-- //페이징 -->

<script>
function goSel(psexamInqireSn ){
	$("#psexamInqireSn").val(psexamInqireSn);
	$("form[name='psexamInqireForm']").attr("action", "/apple/ad/selectPsexamInqirePage.do").submit();
}
function update(psexamInqireSn ){
	$("#psexamInqireSn").val(psexamInqireSn);
	$("form[name='psexamInqireForm']").attr("action", "/apple/ad/updatePsexamInqirePage.do").submit();
}


	function goDel(count, nttSj, psexamInqireSn , selSysId){
		if(!confirm("등록하신 "+nttSj+"("+count+"번)를 완전히 삭제하시겠습니까?")){
			return;
		}
		$.ajax({
			url : "/apple/ad/deleteClPsexamInqire.do",
			type: "POST",
			data: {psexamInqireSn : psexamInqireSn},
			dataType :"JSON",
			success:function(result){
				if(result == 'Y'){
					alert("삭제가 완료되었습니다.");
					location.href= "/apple/ad/selectClPsexamInqireList.do?selSysId="+selSysId;
				}else{
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			},
			error: function(xhr,status, error){
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	}
	
	function goWrite(selSysId){
		location.href = "/apple/ad/insertClPsexamInqirePage.do?selSysId=${selSysId}";
	}
</script>

