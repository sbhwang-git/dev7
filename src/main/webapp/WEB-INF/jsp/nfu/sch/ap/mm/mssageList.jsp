<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="now" value="<%=new java.util.Date()%>" />
<c:set var="sysDate"><fmt:formatDate value="${now}" pattern="YYYY-MM-dd" /></c:set>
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

<c:if test="${ctx eq 'dreameon'}">
	<c:set var="tabCls" value="tab_list" />
</c:if>
<c:if test="${ctx ne 'dreameon'}">
	<c:set var="tabCls" value="tab_st tab_li5" />
</c:if>

<h4 class="tit1 mgt30">쪽지함</h4>
<ul class="${tabCls}">
	<li <c:if test="${sysMap.msgTy eq 'R'}">class="on"</c:if>> 
		<a href="javascript:" onclick="javascript:selectTabInfo('R');">받은쪽지</a>
	</li>
	<li <c:if test="${sysMap.msgTy eq 'W'}">class="on"</c:if>>
		<a href="javascript:" onclick="javascript:selectTabInfo('W');">보낸쪽지</a>
	</li>
</ul>
	
<!-- 디테일Table -->
<form name="mssageListForm" id="mssageListForm" method="post">
	<div class="top_box">
		<section class="boardTop">
			<p class="board-total">
				<span>전체<strong><c:out value="${mssageListPaging.totalCo }" /></strong>명</span> &nbsp;&nbsp;
				<select name="pageIndex" id="srchPaging" class="" title="페이지 목록 수를 선택해주세요.">
					<option value="10" title="10건"
						<c:if test="${mbMap.pageIndex eq '10'}">selected</c:if>>10건</option>
					<option value="20" title="20건"
						<c:if test="${mbMap.pageIndex eq '20'}">selected</c:if>>20건</option>
					<option value="30" title="30건"
						<c:if test="${mbMap.pageIndex eq '30'}">selected</c:if>>30건</option>
					<option value="40" title="40건"
						<c:if test="${mbMap.pageIndex eq '40'}">selected</c:if>>40건</option>
					<option value="50" title="50건"
						<c:if test="${mbMap.pageIndex eq '50'}">selected</c:if>>50건</option>
				</select> &nbsp;
				<span><strong><c:out value="${mssageListPaging.currPage}" />/<c:out value="${mssageListPaging.totalPage}" /></strong>페이지</span>
			</p>
		</section>
								
		<fieldset class="board-srch">
			<div class="sele">
				<div class="search_input">
					<input name="srchMber" id="srchMber" title="회원명 또는 아이디 입력"
						class="txt" type="text" value="${sysMap.srchMber}" style="width: 300px"
						placeholder="회원명 또는 아이디 입력">
					<button type="button" onclick="javascript:goSrchMssage()"
						title="검색" class="btnSearch">검색</button>
				</div>
			</div>
		</fieldset>
	</div>
	
	<input type="hidden" name="sysId" value="<c:out value="${sysMap.sysId }"/>">
	<input type="hidden" name="msgTy" id="msgTy" value="${sysMap.msgTy }">
	<input type="hidden" name="msgSn" id="msgSn" value="">
	
	<table class="select_tb mberList">
		<colgroup>
			<col style="width: 5%;" >
			<col style="width: 10%;" >
			<col style="width: 30%;" >
			<col style="width: 10%;" >
			<col style="width: 15%;" >
		</colgroup>
		<thead>
			<tr>
				<th class="ac">번호</th>
				<th class="ac"><c:if test="${sysMap.msgTy eq 'R' }">보낸사람</c:if>
				<c:if test="${sysMap.msgTy eq 'W' }">받는사람</c:if>
				</th>
				<th class="ac">내용</th>
				<th class="ac">보낸일자</th>
				<th></th>
			</tr>
		</thead>
		<tbody id="mssageList">
			<c:set var="currIdx" value="${mberListPaging.maxIdx }" />
			<c:forEach items="${mssageListPaging.list }" var="mg" varStatus="status">
			<tr>
			<td class="ac"><c:out value="${status.count}" /></td>
			<td class="ac"><c:if test="${sysMap.msgTy eq 'R' }">${mg.regNm } ( ${mg.regId} )</c:if>
			<c:if test="${sysMap.msgTy eq 'W' }">${mg.mberNm} ( ${mg.rcverId } )</c:if>
			</td>
			<td >${mg.mssageCn }</td>
			<td class="ac"><fmt:formatDate value="${mg.regDt }" pattern="YYYY/MM/dd HH:mm" /></td>
			<td class="ac">
				<button type="button" id="mssageInfo" data-id="${mg.mssageSn }" title="취소" class="btn_S btn_sky">상세보기</button>
				<button type="button" id="delMssage" data-id="${mg.mssageSn }" title="취소" class="btn_S btn_red">삭제</button>
			</td>
			</tr>
			<c:set var="currIdx" value="${currIdx-1 }" />
			</c:forEach>
		</tbody>
	</table>
</form>

<c:out value="${mssageListPaging.pageTag }" escapeXml="false" />

<div class="ar mgt20">
	<button type="button" id="cancelBtn_call" title="취소" class="btn btn_dark">돌아가기</button>
</div>

<div id="mssageInfoDiv" class="Pstyle" style=" width: 40%; height: 50%; background-color: #f7f8fc">
	<div id="mssageInfoDivCnt"></div>
</div>

<script type="text/javascript">
//돌아가기
$(document).on('click','#cancelBtn_call',function(){
	 $("#mssageListForm").attr("action","/apple/mm/mber/selectMberList.do").submit();	
	
});

//탭 선택
function selectTabInfo(msgTy){
	$("#msgTy").val(msgTy);
	$("#mssageListForm").attr("action", "/apple/mg/mssage/mssageListPage.do").submit();
	
}

$(function () {
	$("#delMssage").click(function () {
		$("#msgSn").val($(this).attr("data-id"));
		if(!confirm("목록에서 삭제됩니다. 삭제하시겠습니까?")) return;
		$.ajax({
			type : "post",
			url : "/apple/mg/mssage/mssageDelete.do",
			data : $("#mssageListForm").serialize(),
			success : function(data){
				var result = JSON.parse(data);
				if ( result.resultAt == 'Y') {
						alert("완료되었습니다.");
						$("#mssageListForm").attr("action", "/apple/mg/mssage/mssageListPage.do").submit();
				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요." );
				}
			},
			error : function(data){
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}			
		});
		
		
	});
});

function goSrchMssage(){
	$("#mssageListForm").attr("action", "/apple/mg/mssage/mssageListPage.do").submit();
}

	//호출설정(개별)
	 $(document).on('click','#mssageInfo',function() {
		$("#msgSn").val($(this).attr("data-id"));
		 $.ajax({
	    		type : "post",
	    		url : "/apple/mg/mssage/mssageInfoPage.do",
	    		dataType : "html", 
	    		data     : $("#mssageListForm").serialize(),
	    		success : function(data) {
	    			
	    			$('#mssageInfoDivCnt').html(data);
	    			
	    			$('#mssageInfoDiv').bPopup({
	    				modalClose : true,
	    				opacity : 0.7
	    			});
	    			
	    		},
	    		error : function(data) {
	    			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	    		}		
	    	});	
		});
	
</script>    
