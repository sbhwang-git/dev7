<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<% String mi = (String) request.getAttribute("currMenuId"); %>
<style type="text/css">
/* 셀렉트 박스 화살표 여백 때문에 추가 - 온라인 신청 리스트 */
.searchBtn { position:absolute; right:0; top:0; width:30px; height:28px; font-size:0; background:url('/images/sch/ap/btnSrch.gif') no-repeat;}
</style>

<script type="text/javascript" src="/js/sch/calendar.js"></script>
<script type="text/javascript">

$(function(){
	$("#smList").on("click",function(){
		$("#searchForm").attr("action","/apple/rm/reqst/selectReqstSmList.do").submit();	
	});
	
	$("#searchBtn").on("click",function(){
		var srchPaging = $("#srchPaging").val();
		$("#pageIndex").val(srchPaging);
		$("#searchForm").attr("action","/apple/rm/reqst/main.do").submit();	
	});
	
	
	// 전체 선택시 모두 선택
	$(".reqCheckAll").click(function(){
		var reqSnCheck = "";
		if($(".reqCheckAll").is(":checked")){
			$(".reqSnCheck").prop("checked",true);
			for(var i=0; i<$(".reqSnCheck").length;i++){
				if(i==0){
					reqSnCheck += $(".reqSnCheck").eq(i).val();
				}else{
					reqSnCheck += ","+$(".reqSnCheck").eq(i).val();
				}
			}
			
		}else{
			$(".reqSnCheck").prop("checked",false);
		}
		$("#reqstNo").val(reqSnCheck);
	})
	
	// 해당 게시물 선택시 전체 선택 체크 해제
	$(".reqSnCheck").click(function(){
		$(".reqCheckAll").prop("checked",false);
		var reqSnCheck = "";
		$("#reqstNo").val(reqSnCheck);
		for(var i=0; i<$(".reqSnCheck").length;i++){
			if($(".reqSnCheck").eq(i).prop("checked")){
				if(reqSnCheck == ""){
					reqSnCheck = $(".reqSnCheck").eq(i).val();
				}else{
					reqSnCheck += ","+$(".reqSnCheck").eq(i).val();
				}
			}
		}
		$("#reqstNo").val(reqSnCheck);
	})
	
})

// 온라인 신청 등록 페이지
function insertReqstPage(){
	var sysId = $("#sysId").val();
	
	if (sysId == "N") {
		alert("등록할 홈페이지를 선택해주세요.");
		return;
	}
	
	$("#searchForm").attr("action", "/apple/rm/reqst/insertPage.do").submit();
}



// 온라인 신청 상세보기
function selectReqstInfo(id){
	$("input[name='reqstNo']").val(id);
	$("#searchForm").attr("action", "/apple/rm/reqst/viewPage.do").submit();
}

// 자동승인
$(document).on("click", ".autoConfm", function(){
	var confmVal = $(".autoConfm").attr("data-val");
	var sysId = $("#sysId").val();
	if (sysId == "N") {
		alert("홈페이지를 선택해주세요.");
		return;
	}
	
	if (confmVal == "Y") {
		if (!confirm("자동승인을 사용하시겠습니까?"))
			return;
	} else {
		if (!confirm("자동승인을 해제하시겠습니까?"))
			return;		
	}
	
	$.ajax({
		type : "post",
		url : '/apple/rm/reqst/updateReqstConfmInfo.do',
		data :  {
			sysId : sysId,
			atmcConfmAt : confmVal
		},
		dataType : "json",
		success : function(data) {
			if (confmVal == "Y") {
				if (data == 1) {
					$(".autoConfm").attr("data-val", "N");
					$(".autoConfm").html("자동승인 OFF");
					$(".autoConfm").attr("title", "자동승인 OFF");
					$(".autoConfmStatus").html("ON");
					alert("설정되었습니다.");
				}
			} else {
				if (data == 1) {
					$(".autoConfm").attr("data-val", "Y");
					$(".autoConfm").html("자동승인 ON");
					$(".autoConfm").attr("title", "자동승인 ON");
					$(".autoConfmStatus").html("OFF");
					alert("해제되었습니다.");
				}
			}
		},
		error : function(data) {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}		
	});		
});


//삭제 및 미사용 
function deleteReqst (value){
	
	var url = "/<c:out value='${ctx}'/>/rm/reqst/reqstDelete.do";
	
	if(value == "Y"){
		if (!confirm("사용하시겠습니까?"))
			return;
		url = "/<c:out value='${ctx}'/>/rm/reqst/reqstUseUpdate.do";
	}else if(value == "D"){
		if (!confirm("삭제하시겠습니까?"))
			return;
	}else{
		if (!confirm("미사용하시겠습니까?"))
			return;
	}
	
	$("#reqstUseCheck").val(value);
	
	$.ajax({
		type : "post",
		url : url,
		data : $("form[name='searchForm']").serialize(),
		dataType : "json",
		success : function(data) {
			if (data > 0){
				if(value == "Y"){
					alert("사용 변경 하였습니다.");
				}else if(value == "D"){
					alert("삭제되었습니다.");
				}else{
					alert("미사용되었습니다.");
				}
				$("#searchForm").attr("action","/apple/rm/reqst/main.do").submit();	
			} else {
				if(value == "Y"){
					alert("사용 변경 실패하였습니다.");
				}else if(value == "D"){
					alert("삭제를 실패하였습니다.");
				}else{
					alert("미사용처리를 실패하였습니다.");
				}
			}
		},
		error : function(data) {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}		
	});	
}

</script>

<h4 class="tit1 mgt30">온라인 신청 목록
</h4>
<br>
	<form id="searchForm" name="searchForm" method="post">
<div class="top_box">
		<input type="hidden" name="sysId" id="sysId" value="${getMap.sysId}" />
		<input type="hidden" id="pageIndex" name="pageIndex" value=""> 
		<input type="hidden" name="reqstNo" id="reqstNo" value="">
		<input type="hidden" name="reqstUseCheck" id="reqstUseCheck" value="">
		<input type="hidden" name="reqstGroupId" id="reqstGroupId" value="${getMap.reqstGroupId }">
				
		<section class="boardTop">
			<p class="board-total">
				<c:if test="${!empty selSysId && selSysId ne 'N'}">
					<span>전체<strong><c:out value="${reqstListPaging.totalCoComma}"/></strong>건</span> 
					<span class="mgl10"><strong class="pc_blue"><c:out value="${reqstListPaging.currPage}"/></strong>/<c:out value="${reqstListPaging.totalPage}"/> 페이지</span>
				</c:if>
				
				&nbsp;&nbsp;
				<select name="srchPaging" id="srchPaging" class="" title="페이지 목록 수를 선택해주세요.">
					<option value=10 title="10" <c:if test="${getMap.pageIndex eq '10' }">selected</c:if>>10건</option>
					<option value=20 title="20" <c:if test="${getMap.pageIndex eq '20' }">selected</c:if>>20건</option>
					<option value=30 title="30" <c:if test="${getMap.pageIndex eq '30' }">selected</c:if>>30건</option>
					<option value=40 title="40" <c:if test="${getMap.pageIndex eq '40' }">selected</c:if>>40건</option>
					<option value=50 title="50" <c:if test="${getMap.pageIndex eq '50' }">selected</c:if>>50건</option>
				</select>
				&nbsp;&nbsp;
				
<%-- 				<c:if test="${!empty selSysId}"> --%>
<%-- 					<c:if test="${autoConfm eq 'N'}"> --%>
<!-- 						<span>[자동승인상태 : <strong class="autoConfmStatus">OFF</strong>]</span> -->
<!-- 						<button class="btn_S btn_default autoConfm" data-val="Y" type="button" title="자동승인 ON">자동승인 ON</button>	 -->
<%-- 					</c:if> --%>
<%-- 					<c:if test="${autoConfm eq 'Y'}"> --%>
<!-- 						<span>[자동승인상태 : <strong class="autoConfmStatus">ON</strong>]</span> -->
<!-- 						<button class="btn_S btn_default autoConfm" data-val="N" type="button" title="자동승인 OFF">자동승인 OFF</button>	 -->
<%-- 					</c:if>	 --%>
<%-- 				</c:if>			 --%>
				
				<input name="srchTxt" id="srchTxt" title="검색단어" class="txt" type="text" value="${srchTxt}" placeholder="신청제목 입력" style=" margin-right: 35px;">
				<button type="button" title="검색" class="btn_M btn_green searchBtn" id="searchBtn">검색</button>	
			</p>
			<c:if test="${!empty selSysId && selSysId ne 'N'}">
				<fieldset class="board-srch">
					<div class="sele">
						<div class="search_input">
						<c:if test="${reqstAu eq 'Y'}">
							<button class="btn btn_blue" onclick="javascript:deleteReqst('Y');" type="button" title="사용">사용</button>
							<button class="btn btn_green" onclick="javascript:deleteReqst('N');" type="button" title="미사용">미사용</button>
							<button class="btn btn_blue" onclick="javascript:insertReqstPage();" type="button" title="등록">등록</button>
						</c:if>
							
							<button class="btn btn_red" onclick="javascript:deleteReqst('D');" type="button" title="삭제">삭제</button>
							<c:if test="${getMap.author ne null }">
			         			<button type="button" class="btn btn_dark" id="smList">홈페이지 목록</button>
		         			</c:if> 
						</div>
					</div>
				</fieldset>
			</c:if>
		</section>
</div>

<table class="select_tb">
	<colgroup>
		<col style="width: 3%;">
		<col style="width: 3%;">
		<col style="width: 10%;">
		<col style="width: 6%;">
		<col style="width: 6%;">
		<col style="width: 15%;">
		<col style="width: 6%;">
		<col style="width: 8%;">
	</colgroup>
	<tbody>
		<tr>
			<th scope="col" class="ac"><input type="checkbox" class="reqCheckAll" value="All"> </th>
			<th scope="col" class="ac">번호</th>
<!-- 			<th scope="col" class="ac">신청자</th> -->
<!-- 			<th scope="col" class="ac">타입</th> -->
<!-- 			<th scope="col" class="ac">승인여부</th> -->
			<th scope="col" class="ac">신청제목</th>
			<th scope="col" class="ac">현/정원</th>
			<th scope="col" class="ac">대상</th>
			<th scope="col" class="ac">신청기간</th>
			<th scope="col" class="ac">신청등록일</th>
			<th scope="col" class="ac">사용여부</th>
		</tr>
		<c:set var="currIdx" value="${reqstListPaging.maxIdx}" />
		<c:forEach items="${reqstListPaging.list}" var="reqstList" varStatus="status">
			<tr class="ac">
				<td class="ac" scope="col"><input type="checkbox" class="reqSnCheck" value="${reqstList.reqstNo}"></td>
				<td class="ac" scope="col"><c:out value="${currIdx}"/></td>
<%-- 				<td scope="col"><c:out value="${reqstList.mberNm}"/>(<c:out value="${reqstList.creatId}"/>)</td> --%>
<!-- 				<td scope="col"> -->
<%-- 					<c:if test="${reqstList.reqstTy eq '1'}">수강</c:if> --%>
<%-- 					<c:if test="${reqstList.reqstTy eq '2'}">기타활동</c:if> --%>
<!-- 				</td> -->
<!-- 				<td scope="col"> -->
<%-- 					<c:choose> --%>
<%-- 						<c:when test="${reqstList.reqstConfmSttus eq 'C'}">승인</c:when> --%>
<%-- 						<c:when test="${reqstList.reqstConfmSttus eq 'R'}">승인취소</c:when> --%>
<%-- 						<c:otherwise>승인대기</c:otherwise> --%>
<%-- 					</c:choose>				 --%>
<!-- 				</td> -->
				<td scope="col">
					<a href="#info" onclick="javascript:selectReqstInfo('<c:out value="${reqstList.reqstNo}"/>'); return;"><c:out value="${reqstList.reqstSj}"/></a>
				</td>
				<td scope="col">
					<c:if test="${empty reqstList.nowReqstNmpr}">0/</c:if>
					<c:if test="${!empty reqstList.nowReqstNmpr}"><c:out value="${reqstList.nowReqstNmpr}"/>/</c:if>
					<c:out value="${reqstList.reqstNmpr}"/>
				</td>
				<td scope="col">
					<c:out value="${reqstList.reqstTrget}"/>
				</td>				
				<td scope="col">
					<c:choose>
						<c:when test="${reqstList.reqstPdUseAt eq 'Y'}">
							
							<c:out value="${reqstList.reqstBgnde}"/> 
							&nbsp;
							<c:if test="${not empty reqstList.reqstBgndeTime }">
							<c:set var="stimeSplit" value="${fn:split(reqstList.reqstBgndeTime,':') }" />
							${stimeSplit[0]}
							시 
							${stimeSplit[1]}
							분&nbsp;&nbsp;~&nbsp;&nbsp;
							<c:out value="${reqstList.reqstEndde}"/> 
							&nbsp;
							</c:if>
							<c:if test="${not empty reqstList.reqstEnddeTime }">
							<c:set var="etimeSplit" value="${fn:split(reqstList.reqstEnddeTime,':') }" />
							${etimeSplit[0]}
							시
							${etimeSplit[1]}
							분
							</c:if>
						</c:when>
						<c:otherwise>무기한</c:otherwise>
					</c:choose>
				</td>
				<td scope="col"><c:out value="${reqstList.creatDt}"/></td>
				<td scope="col">
					<c:if test="${reqstList.useAt eq 'Y'}">사용</c:if>
					<c:if test="${reqstList.useAt eq 'N'}">미사용</c:if>
				</td>
				<c:set var="currIdx" value="${currIdx-1}" />
			</tr>		
		</c:forEach>
	</tbody>
</table>
</form>
<c:out value="${reqstListPaging.pageTag}" escapeXml="false"/>
