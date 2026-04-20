<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<form id="searchForm" name="searchForm">
	<input type="hidden" name="sysId" id="sysId" value ="<c:out value='${sysId}'/>" />
	<input type="hidden" name="clasInqireSn" id="clasInqireSn" value ="<c:out value='${clasMap.clasInqireSn}'/>" />
	<div class="box_st2 mgb20">
        <p class="pc_blue fs_22">학년반조회</p>
        <p>※ 조회하고자 하는 학생의 조회조건항목을 각각 입력해 주세요.</p>
        <p>※ 조회조건2는 숫자만 입력가능합니다.</p>
        <p class="ar"><img src="/images/sch/com/imgsearch_1.gif"></p>
    </div>
	<div class="table_st">
		<table>
			<caption>
				<c:out value="${clasMap.clasInqireSn}" />
				※  조회하고자 하는 학생의 조회조건항목을 각각 입력해 주세요.
			</caption>
			<colgroup>
				<col style="width: 20%">
				<col style="width: 80%">
			</colgroup>
			 <tbody>
                 <tr>
                     <th><label for="aditCol1">조회조건항목1</label></th>
                     <td class="al"><input type="text" id="aditCol1" name="aditCol1" maxlength="20" style="width:50%;" value="" onkeyup="onNextFocus('aditCol2')"></td>
                 </tr>
                 <tr>
                     <th><label for="aditCol2">조회조건항목2</label></th>
                     <td class="al"><input type="text" id="aditCol2" name="aditCol2" style="width:50%;" maxlength="20" value="" >
                     <span class="btn_st"><a title="새창" class="blue mini" href="javascript:" id="btn_search">검색</a></span></td>
                 </tr>
             </tbody>
		</table>
	</div>
</form>

<div class="btn_st ar mgt20">
	<span class="btn_st"><a title="목록" href="/<c:out value="${ctx}"/>/ad/selectClClasInqireList.do">목록</a></span>
</div>

<script>
	$(document).ready(function() {	
		$("#aditCol1").focus();
	});
	
	
	$('#aditCol2').keypress(function(event){
	    if ( event.which == 13 ) {
	    	go_search();
	    	return false;
	    }
	});
	
	
	$("#btn_search").click(function(){
		go_search();
	});
	
	function go_search(){
		if($("#aditCol1").val() == ""){
			alert("이름을 입력해주세요.");
			$("#aditCol1").focus();
			return;
		}
		if($("#aditCol2").val() == ""){
			alert("생년월일을 입력해주세요.");
			$("#aditCol2").focus();
			return;
		}
		var forms = $("#searchForm");
		var sysId = $("#sysId").val();
		forms.attr("action", "/<c:out value="${ctx}"/>/ad/selectClClasInqireSearch.do");
		forms.submit();
	}
</script>
