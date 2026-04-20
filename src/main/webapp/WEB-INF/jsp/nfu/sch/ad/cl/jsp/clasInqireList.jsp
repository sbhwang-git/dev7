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
<form id="clasInqireForm" name="clasInqireForm"  method="post">
	<input type="hidden" name="selSysId" id="selSysId" value="<c:out value='${selSysId}'/>"/>
	<input type="hidden" name="clasInqireSn" id="clasInqireSn" value=""/>
</form>
		<table class="select_tb sysList">
			<colgroup>
				<col style="width: 10%;"  >
				<col style="width: 60%;"  >
				<col style="width: 30%;"  >
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>반배정 목록</th>
					<th></th>
				</tr>
			</thead>
			<tbody class="select_tb">
				<c:set var="currIdx" value="${clasList.maxIdx }" />
				<c:forEach var="list" items="${clasList.list}" varStatus="status">
					<tr>
						<td><c:out value="${status.count}" /></td>
						<td><c:out value='${list.nttSj}'/></td>
						<td>
							<a href="javascript:" onClick="goSel('<c:out value="${list.clasInqireSn}"/>')" class="btn btn_green">조회</a>
							<a href="javascript:" onClick="update('<c:out value="${list.clasInqireSn}"/>')" class="btn btn_yellow ">수정</a>
							<a href="javascript:" onClick="goDel('${status.count}','${list.nttSj}','<c:out value="${list.clasInqireSn}"/>' , '<c:out value="${list.sysId}"/>')" class="btn btn_red">삭제</a>
						</td>
					</tr>
					<c:set var="currIdx" value="${currIdx-1 }" />
				</c:forEach>
			</tbody>
		</table>
		<div class="btn_st ar mgt20">
			<a href="javascript:" onClick="goWrite('<c:out value="${selSysId}"/>');" title="신규 등록" class="blue" id="btnInt">신규 등록</a>
			<c:if test="${adminAt eq 'Y' }">
			<a title="시스템 목록" href="/apple/ad/selectClClasInqireSysList.do" id="goSysList" >시스템 목록</a>
			</c:if>
		</div>
		
<!-- 페이징 -->
<c:out value="${clasList.pageTag }" escapeXml="false" />
<!-- //페이징 -->


<script>
	function goSel(clasInqireSn ){
		$("#clasInqireSn").val(clasInqireSn);
		$("form[name='clasInqireForm']").attr("action", "/apple/ad/selectClClasInqirePage.do").submit();
	}
	function update(clasInqireSn ){
		$("#clasInqireSn").val(clasInqireSn);
		$("form[name='clasInqireForm']").attr("action", "/apple/ad/updateClClasInqirePage.do").submit();
	}
	
	function goDel(count, nttSj, clasInqireSn , selSysId){
		if(!confirm("등록하신 "+nttSj+"("+count+"번)를 완전히 삭제하시겠습니까?")){
			return;
		}
		$.ajax({
			url : "/apple/ad/deleteClClasInqire.do",
			type: "POST",
			data: {clasInqireSn : clasInqireSn},
			dataType :"JSON",
			success:function(result){
				if(result == 'Y'){
					alert("삭제가 완료되었습니다.");
					location.href= "/apple/ad/selectClClasInqireList.do?selSysId=" + selSysId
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
		location.href = "/apple/ad/insertClClasInqirePage.do?selSysId=${selSysId}";
	}
</script>


