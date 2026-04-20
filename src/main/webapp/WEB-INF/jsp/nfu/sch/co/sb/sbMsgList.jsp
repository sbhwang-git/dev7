<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="now" value="<%=new java.util.Date()%>" />
<c:set var="sysDate"><fmt:formatDate value="${now}" pattern="YYYY-MM-dd" /></c:set>

<c:set var="sysInfoKey" value="${ssId }_SSsysInfo_${ctx }" />	
<c:set var="sysInfo" value="${sessionScope[sysInfoKey]}" />
 
<style>
.Pstyle {
	opacity:0;
	display:none;
	position:relative;
	width:auto;
	border:5px solid #fff;
	padding:20px;
	background-color:#fff;
}

</style>
<link rel="stylesheet" href="/css/sch/web/dreameon/layout.css" media="all"> <!-- 레이아웃 css -->
<link rel="stylesheet" href="/css/sch/web/dreameon/sub.css" media="all"> <!-- 서브 css -->

<c:import url="/WEB-INF/jsp/nfu/sch/ad/mp/tab.jsp">
	<c:param name="tabTy" value="7" />
</c:import>

<ul class="tab_list">
	<li <c:if test="${sysMap.msgTy eq 'R'}">class="on"</c:if>> 
		 <a href="javascript:" onclick="javascript:selectTabInfo('R');">받은쪽지</a>
	</li>
	<li <c:if test="${sysMap.msgTy eq 'W'}">class="on"</c:if>>
		<a href="javascript:" onclick="javascript:selectTabInfo('W');">보낸쪽지</a>
	</li>
</ul>

<!-- <h4 class="tit1 mgt30">쪽지함</h4> -->
<!-- 디테일Table -->
<form name="mssageListForm" id="mssageListForm" method="post">
	<input type="hidden" name="sysId" value="<c:out value="${sysMap.sysId }"/>">
	<input type="hidden" name="msgTy" id="msgTy" value="${sysMap.msgTy }">
	<input type="hidden" name="msgSn" id="msgSn" value="">
	
	<div class="tbl_list tbl_st" style="margin-top:2rem;">
		<table>
			<caption>
				<c:if test="${sysMap.msgTy eq 'R' }">받은쪽지함</c:if>
				<c:if test="${sysMap.msgTy eq 'W' }">보낸쪽지함</c:if>
			</caption>
			<colgroup>
				<col style="width: 5%;" >
				<col style="width: 15%;" >
				<col>
				<col style="width: 15%;" >
				<col style="width: 18%;" >
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<c:if test="${sysMap.msgTy eq 'W' }">
						<th>소속</th>
					</c:if>
					<th>
						<c:if test="${sysMap.msgTy eq 'R' }">보낸사람</c:if>
						<c:if test="${sysMap.msgTy eq 'W' }">받는사람</c:if>
					</th>
					<th>내용</th>
					<th>보낸일자</th>
					<th></th>
					
				</tr>
			</thead>
			<tbody id="mssageList">
			<c:forEach items="${mssageListPaging.list }" var="mg" varStatus="status">
				<tr>
					<td class="ac"><c:out value="${status.count}" /></td>
					<c:if test="${sysMap.msgTy eq 'W' }">
						<td><c:out value="${mg.insttNm}" /></td>
					</c:if>
					<td class="ac">
						<c:if test="${sysMap.msgTy eq 'R' }">
							<c:out value="${mg.insttNm}" /> 홈페이지 관리자
						</c:if>
						<c:if test="${sysMap.msgTy eq 'W' }">
							<c:out value="${mg.mberNm}" />
						</c:if>
					</td>
					<td >${mg.mssageCn }</td>
					<td class="ac"><fmt:formatDate value="${mg.regDt }" pattern="YYYY/MM/dd HH:mm" /></td>
					<td class="ac">
						<button type="button" onclick="fn_mssageInfoPage(this)" data-id="${mg.mssageSn }" class="btn_S btn_sky">상세보기</button>
						<button type="button" onclick="fn_mssageDelete(this)" data-id="${mg.mssageSn }" title="취소" class="btn_S btn_red">삭제</button>
					</td>
				</tr>
			</c:forEach>
			</tbody>
		</table>
	</div>
</form>

<div class="portal_btm_btns">
	<a href="javascript:" onclick="insertMsg()" title="쪽지쓰기 새창열림" class="portal_btn1 portal_blue">쪽지쓰기</a>
	<!-- <button type="button" id="cancelBtn_call" title="취소" class="btn btn_dark">돌아가기</button> -->
</div>

<div id="mssageInfoDiv" class="Pstyle" style=" width: 40%; height: 50%; background-color: #f7f8fc">
	<div id="mssageInfoDivCnt"></div>
</div>

<script type="text/javascript">
/* //돌아가기
$(document).on('click','#cancelBtn_call',function(){
	 $("#mssageListForm").attr("action","/${ctx}/sb/sbscrb/selectSbscrbInfo.do").submit();	
	
}); */

//쪽지쓰기
function insertMsg() {
	window.open("" ,"mssageListForm", "toolbar=no, width=550, height=430 , directories=no, status=no, resizable=no");

    var frm =document.mssageListForm;
    frm.action = "/${ctx}/mg/mssage/mssageInsertPage.do";
    frm.target ="mssageListForm";
    frm.method ="post";
    frm.submit();
}

$(function () {
	if("<c:out value='${sysInfo.webUseAt}'/>" === 'Y'){
		$('#page_title_wb').text("쪽지함");
		$('#side_content_wb h1').text("쪽지함");
	}else{
		$('#pageTitle').text("쪽지함");
		$('#sideContent h1').text("쪽지함");
	}
});

//탭 선택
function selectTabInfo(msgTy){
	$("#msgTy").val(msgTy);
	$("#mssageListForm").attr("action", "/${ctx}/mg/mssage/mssageListPage.do").submit();
	
}

function fn_mssageInfoPage(btn){
	const dataId = btn.getAttribute("data-id");
	$("#msgSn").val(dataId);
	window.open("" ,"mssageListForm",
	" width=580, height=420 , toolbar=no, scrollbars=no, status=no, resizable=no");
	
	var frm =document.mssageListForm;
	frm.action = "/${ctx}/mg/mssage/mssageInfoPage.do";
	frm.target ="mssageListForm";
	frm.method ="post";
	frm.submit();
}

function fn_mssageDelete(btn){
	const dataId = btn.getAttribute("data-id");
	$("#msgSn").val(dataId);
	
	if(!confirm("목록에서 삭제됩니다. 삭제하시겠습니까?")) return;
	
	$.ajax({
		type : "post",
		url : "/${ctx}/mg/mssage/mssageDelete.do",
		data : $("#mssageListForm").serialize(),
		success : function(data){
			var result = JSON.parse(data);
			if ( result.resultAt == 'Y') {
					alert("완료되었습니다.");
					$("#mssageListForm").attr("action", "/${ctx}/mg/mssage/mssageListPage.do").submit();
			} else {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요." );
			}
		},
		error : function(data){
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}			
	});
}
	
</script>    
