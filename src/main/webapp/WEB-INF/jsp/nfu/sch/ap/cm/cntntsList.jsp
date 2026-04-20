<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<link href="/css/sch/com/jquery/jquery-confirm.min.css" rel="stylesheet">
<style type="text/css">
.select2-container .select2-choice .select2-arrow { right:-5px !important }
.srchBtn { position:absolute; right:0; top:0; width:30px; height:28px; font-size:0; background:url('/images/sch/ap/btnSrch.gif') no-repeat;}
</style>

<h4 class="tit1">콘텐츠 목록</h4>
<form id="cntntsSrchForm" method="post">
<input type="hidden" name="sysId" id="sysId" value="${getMap.sysId}" />
<input type="hidden" name="pageIndex" id="pageIndex" value="<c:out value="${getMap.pageIndex}"/>" />
<input type="hidden" name="cntntsId" value="" />
<div class="top_box">
	<section class="boardTop">
		<p class="board-total">
			<span>전체 <strong class="pc_blue"><c:out value="${cntntsListPaging.totalCoComma}"/> </strong>건</span>
			<span class="mgl10"><strong class="pc_blue"><c:out value="${cntntsListPaging.currPage}"/></strong>/<c:out value="${cntntsListPaging.totalPage}"/> 페이지</span>
			&nbsp;&nbsp;
			<select name="srchPaging" id="srchPaging" class="" title="페이지 목록 수를 선택해주세요.">
				<option value=10 title="10" <c:if test="${getMap.pageIndex eq '10' }">selected</c:if>>10건</option>
				<option value=20 title="20" <c:if test="${getMap.pageIndex eq '20' }">selected</c:if>>20건</option>
				<option value=30 title="30" <c:if test="${getMap.pageIndex eq '30' }">selected</c:if>>30건</option>
				<option value=40 title="40" <c:if test="${getMap.pageIndex eq '40' }">selected</c:if>>40건</option>
				<option value=50 title="50" <c:if test="${getMap.pageIndex eq '50' }">selected</c:if>>50건</option>
			</select>
			&nbsp;&nbsp;
			<input type="text" class="txt" name="srchTxtCntnts" id="srchTxtCntnts" title="콘텐츠 입력" value="<c:out value="${srchTxtCntnts}"/>" placeholder="콘텐츠 이름 입력" style=" margin-right: 30px;">
			<button type="button" onclick="javascript:goSearch()" title="검색" class="btn btn_green srchBtn">검색</button>
		</p>
		<fieldset class="board-srch">
			<div class="sele">
				<div class="search_input">
					<button class="btn btn_blue" id="btnInsertCntntsView" type="button">콘텐츠 등록</button>
					<c:if test="${getMap.author ne null }">
	         			<button type="button" class="btn btn_dark" id="smList">홈페이지 목록</button>
         			</c:if> 
				</div>
			</div>
		</fieldset>
	</section>						
</div>
</form>

<table class="select_tb mgt20">
	<colgroup>
		<col style="width: 5%;">
 		<col style="width: 15%;">
        <col style="width: 10%;">
        <col style="width: 25%;">
        <col style="width: 15%;">
        <col style="width: 15%;">
        <col style="width: 15%;">
    </colgroup>
	<thead>
		<tr>
			<th class="ac">번호</th>
			<th class="ac">홈페이지</th>
			<th class="ac">콘텐츠 아이디</th>
			<th class="ac">콘텐츠명</th>
			<th class="ac">최종수정일</th>
			<th class="ac">내용보기</th>
			<th class="ac">미리보기</th>
		</tr>
	</thead>
	<tbody>
		<c:set var="currIdx" value="${cntntsListPaging.maxIdx}" />
		<c:forEach items="${cntntsListPaging.list}" var="cntntsList">
			<tr class="ac">
				<td class="ac"><c:out value="${currIdx}"/></td>
				<td><c:out value="${cntntsList.sysNm}"/></td>
				<td class="ac"><c:out value="${cntntsList.cntntsId}"/></td>
				<td><c:out value="${cntntsList.cntntsNm}" /></td>
				<td class="ac">
					<c:if test="${empty cntntsList.updtDt}">
						<c:out value="${cntntsList.creatDt}"/>
					</c:if>
					<c:if test="${not empty cntntsList.updtDt}">
						<c:out value="${cntntsList.updtDt}"/>
					</c:if>
				</td>
				<td class="ac"><a id="selectCntntsView" class="btn_M btn_green" href="#info" data-id="<c:out value="${cntntsList.cntntsId}"/>">내용보기</a></td>
				<td class="ac">
					<a class="btn_M btn_green" href="#preview" onclick="javascript:cntntsPreview('<c:out value="${cntntsList.cntntsId}"/>')">미리보기</a>
					<!-- 
					<a href="/<c:out value="${cntntsList.sysId}"/>/cm/cntnts/selectCntntsList.do?cntntsId=<c:out value   ="${cntntsList.cntntsId}"/>" class="btn_S btn_blue"
					onclick="window.open(this.href, '<c:out value="${cntntsList.cntntsNm}"/>', 'width=1300, height=900, scrollbars=yes, resizable=yes'); return;" target="_blank">미리보기</a>
					 -->
				</td>
			</tr>
			<c:set var="currIdx" value="${currIdx - 1}" />
		</c:forEach>
	</tbody>
</table>

<!-- 페이징 -->
<c:out value="${cntntsListPaging.pageTag}" escapeXml="false"/>
<!-- //페이징 -->

<script src="/js/sch/jquery-confirm.min.js"></script>
<script type="text/javascript">

$("#smList").on("click",function(){
	$("#cntntsSrchForm").attr("action","/apple/cm/cntnts/selectCntntsSmList.do").submit();	
});

//검색
function goSearch() {
	var forms = document.cntntsSrchForm;
	//페이지 목록 수 설정
	var index_val = $("#srchPaging option:selected").val();
	$("#pageIndex").val(index_val);
	
	//기관 코드 설정
	$("#cntntsSrchForm").attr("action", "/apple/cm/cntnts/selectCntntsList.do").submit();
}

//홈페이지 검색 (엔터)
$(document).on("keydown", "input[name='srchTxtCntnts']", function(key){
    if (key.keyCode == 13) {
		var index_val = $("#srchPaging option:selected").val();
		$("#pageIndex").val(index_val);

		$("#cntntsSrchForm").attr("action", "/apple/cm/cntnts/selectCntntsList.do").submit();
    }
});

// 상세보기 버튼 클릭
$(document).on('click', '#selectCntntsView', function(){	
	$("input[name='cntntsId']").val($(this).attr("data-id"));
	$("#cntntsSrchForm").attr("action", "/apple/cm/cntnts/selectCntntsInfo.do").submit();
});

// 콘텐츠 등록 버튼 클릭
$(document).on('click', '#btnInsertCntntsView', function(){
	$("#cntntsSrchForm").attr("action", "/apple/cm/cntnts/insertCntntsPage.do").submit();
});

// 미리보기
function cntntsPreview(key){
	
	if (key == "") {
		alert("미리보기를 할 수 없습니다.");
		return;
	}
	
	$.ajax({
		type : "post",
		url : "/apple/cm/cntnts/preview.do",
		data : { 
			cntntsId : key,
			sysId : $("#sysId").val()
		},
		success : function(data) {
			$.confirm({
				title : '<h3 class="tit1">콘텐츠 미리보기<h3>',                                  
				boxWidth : '80%',
				useBootstrap : false,
				content : data,
 				buttons : {
					close : {
						text: '닫기',
						btnClass: 'btn-dark popClose'
					}
				},
			})
		},
		error : function(data) {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}		
	});	
}
</script>