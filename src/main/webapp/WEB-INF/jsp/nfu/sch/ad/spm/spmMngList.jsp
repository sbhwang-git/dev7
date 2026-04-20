<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<h4 class="tit1">학교 현황 목록</h4>

<form id="listForm" name="listForm" method="post">
	<input type="hidden" name="sysId" value="">
	<input type="hidden" name="sysNm" value="">
	<input type="hidden" name="schulSn" id="schulSn" value="">
	<div class="top_box">
		<section class="boardTop">
			<p class="board-total">
				<span>전체<strong><c:out value="${spmListPaging.totalCoComma}"/></strong>건</span>
				<select name="pageList" id="pageList" title="목록 수를 선택해주세요" style="width: 50px;">
					<option value="10" title="10건" <c:if test="${pageList eq '10'}">selected="selected"</c:if>>10건</option>
					<option value="20" title="20건" <c:if test="${pageList eq '20'}">selected="selected"</c:if>>20건</option>
					<option value="30" title="30건" <c:if test="${pageList eq '30'}">selected="selected"</c:if>>30건</option>
					<option value="40" title="40건" <c:if test="${pageList eq '40'}">selected="selected"</c:if>>40건</option>
					<option value="50" title="50건" <c:if test="${pageList eq '50'}">selected="selected"</c:if>>50건</option>
				</select>&nbsp;&nbsp;
				<span><strong><c:out value="${spmListPaging.currPage}"/>/<c:out value="${spmListPaging.totalPage}"/></strong>페이지</span>
				<input name="srchSj" id="srchSj" title="학교명 입력" class="txt" value="<c:out value="${srchSj}"/>" placeholder="학교명 입력" type="text">
				<button type="submit" title="검색" class="btnSearch">검색</button>
			</p>
			<%-- <fieldset class="board-srch" style="float:left">
				<div class="sele">
					<div class="search_input">
						<input name="srchSj" id="srchSj" title="홈페이지명 입력" class="txt" value="<c:out value="${srchSj}"/>" placeholder="홈페이지명 입력" type="text">
						<button type="submit" title="검색" class="btnSearch">검색</button>
					</div>
				</div>
			</fieldset> --%>
			<fieldset class="board-srch">
				<button type="button" id="insertPageBtn" title="등록" class="btn btn_blue">등록</button>
			 </fieldset>
		</section>
	</div>
	
	<table class="select_tb">
		<colgroup>
			<col style="width: 10%;">
			<col style="width: 18%;">
			<col style="width: 18%;">
			<col style="width: 18%;">
			<col style="width: 18%;">
			<col style="width: 18%;">
			<col>
		</colgroup>
		<thead>
			<tr>
				<th class="ac">순번</th>
				<th class="ac">학교명</th>
				<th class="ac">지역</th>
				<th class="ac">학교급</th>
				<th class="ac">전화번호</th>
				<th class="ac"></th>
			</tr>
		</thead>
		<tbody>
			<c:set var="currIdx" value="${spmListPaging.maxIdx}" />
			<c:forEach items="${spmListPaging.list}" var="list" varStatus="status">
				<tr>
					<td scope="col" class="ac"><c:out value="${currIdx}"/></td>
					<td class="col" class="ac"><c:out value="${list.schulNm}"/></td>
					<td scope="col" class="ac"><c:out value="${list.areaCd}"/></td>
					<td scope="col" class="ac"><c:out value="${list.schulSe}"/></td>
					<td scope="col" class="ac"><c:out value="${list.schulTelno}"/></td>
					<td scope="col" class="ac">
						<a href="javascript:goView('<c:out value="${list.schulSn}"/>')" class="btn btn_green">조회</a>
						<a href="javascript:goUpdate('<c:out value="${list.schulSn}"/>')" class="btn btn_yellow">수정</a>
						<a href="javascript:goDelete('<c:out value="${list.schulSn}"/>')" class="btn btn_red">삭제</a>
					</td>
					<c:set var="currIdx" value="${currIdx - 1}" />
				</tr>
			</c:forEach>
		</tbody>
	</table>
</form>

<c:out value="${spmListPaging.pageTag}" escapeXml="false"/>

<script type="text/javascript">
//등록페이지 
$(document).on('click', '#insertPageBtn', function() {
	$("#listForm").attr("action", "/apple/func/spm/insertSpmPage.do").submit();
});

//조회페이지 
function goView(sn) {
	$("#schulSn").val(sn);
	$("#listForm").attr("action", "/apple/func/spm/selectSpmInfo.do").submit();
}

//수정페이지 
function goUpdate(sn) {
	$("#schulSn").val(sn);
	$("#listForm").attr("action", "/apple/func/spm/updateSpmPage.do").submit();
}

//삭제
function goDelete(sn) {
	
	if(!confirm("학교를 삭제하시겠습니까?")){
		return false;
	}
	
	$("#schulSn").val(sn);
	
	$.ajax({
		url : "/<c:out value='${ctx}'/>/func/spm/deleteSpmMngInfo.do",
		data : $("#listForm").serialize(),
		success : function(){
			alert("삭제를 완료했습니다.");
			$("#listForm").attr("action", "/${ctx}/func/spm/selectSpmMngList.do").submit();
		},
		error : function(){
			alert("학교 삭제가 일시적으로 원활하지 않아 처리되지 않았습니다."
					+"\n다시 한번 삭제해주시기 바랍니다.");
		}
	});
}

// 바로가기
$(".menuInfo").click(function(){
	$("input[name='sysId']").val($(this).attr("data-id"));
	$("input[name='sysNm']").val($(this).attr("data-nm"));
	$("#listForm").attr("action", "/apple/mn/menu/menuView.do").submit();
});
</script>