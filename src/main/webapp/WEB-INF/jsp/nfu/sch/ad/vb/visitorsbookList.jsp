<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>


<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx}" />
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
</jsp:scriptlet>
<script>

function visitorsBookIns(){
    
	var formData = "";
	

	if ($("#visitorsBookCn").valueEmpty()) {
		alert("방명록내용을 입력해주세요.");
		$("#visitorsBookCn").focus();
		return;
	}


	if (!confirm("등록하시겠습니까?")){
		return;
	}
	
	formData = $("#dataScForm").serialize();

	$.ajax({
		type : "post",
		data : formData,
		url: "/${ctx}/vb/visitorsbookIns.do",
		dataType: "json",
		success : function(data){
			if(data.resultAt=="Y"){
				alert("등록되었습니다");
			window.location.reload();
			}else if(data.resultAt=="U"){
				alert("로그인후 등록이 가능합니다.");
			}else{
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				
			}
		},
		error : function(data){
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});
	
}
function visitorsBookUpUpdate(seq) {
	$(".reply_write"+seq).show();
	$(".reply_con"+seq).hide();
	$(".listForm"+seq).hide();
	$(".updateForm"+seq).show();
}

//방명록 삭제&수정 
function visitorsBookUpDel(reqType,reqSeq){

	var formData = "";
	
	var msg = "";
	$("#checkType").val(reqType);
	$("#visitorsBookSn").val(reqSeq);
	if(reqType == "UP"){
		msg = "방명록을 수정하시겠습니까?";
	}else{
		msg = "방명록을 삭제하시겠습니까?";
	}

	if (!confirm(msg)){
		return;
	}

	formData = $("#dataReForm").serialize();
	$.ajax({
		type : "post",
		data : formData,
		url: "/${ctx}/vb/visitorsbookUpDel.do",
		dataType: "json",
		success : function(data){
			alert(data.resultMsg);
			window.location.reload();
		},
		error : function(data){
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});
	
}

</script>

<div class="board_reply">
	<p class="reply_info">총 <strong><c:out value="${visitorsbookList.maxIdx}"/>개</strong>의 방명록이 있습니다. <span>욕설, 상업적인 내용, 특정사안을 비방하는 내용 등은 예고 없이 삭제될 수 있습니다.</span></p>
	<!-- 방명록 입력 -->
	<form name="dataScForm" id="dataScForm" method="post">
	<input type="hidden" id = "sysId" name="sysId" value="<c:out value="${sysId}"/>"/>
	<input type="hidden" id = "visitorsBookId" name="visitorsBookId" value="<c:out value="${visitorsBookId}"/>" />
		<div class="reply_write">
			<textarea name="visitorsBookCn" id="visitorsBookCn" title="방명록 입력" class="txtArea"></textarea>
			<div class="mgt10">
			</div>
			<a href="javascript:" onclick="visitorsBookIns();">등록</a>
		</div>
	</form>
	<!-- //방명록 입력 -->
	<form name="dataReForm" id="dataReForm" method="post">
	<input type="hidden" id = "checkType" name="checkType" />
	<input type="hidden" id = "visitorsBookSn" name="visitorsBookSn" />
	<ul>
		<c:set var="currIdx" value="${visitorsbookList.maxIdx}" />
		<c:forEach var="list" items="${visitorsbookList.list}">
		<li>
			<p class="data"><c:out value="${currIdx}"/>.&nbsp;<c:out value="${list.regNm}"/> <span><fmt:formatDate value="${list.regDate}" pattern="yyyy-MM-dd"/></span></p>

				<div class="reply_con<c:out value="${list.visitorsBookSn}"/>">
				${fn:replace(list.visitorsBookCn , crlf, '</br>' )}
				</div>
			<c:if test="${sessionScope[loginInfo].mberId == list.regId || homeAdminAuth eq 'Y'}">
			<div class="listForm<c:out value="${list.visitorsBookSn}"/>" >
			<a href="javascript:" onclick="visitorsBookUpUpdate('<c:out value='${list.visitorsBookSn}'/>');" class="btn_reply re_modi">수정</a>
			<a href="javascript:" onclick="visitorsBookUpDel('DEL','<c:out value='${list.visitorsBookSn}'/>');"class="btn_reply re_del">삭제</a>
			</div>
			<div class="updateForm<c:out value="${list.visitorsBookSn}"/>" style="display: none;">
			<a href="javascript:" onclick="visitorsBookUpDel('UP','<c:out value='${list.visitorsBookSn}'/>');" class="btn_reply re_modi">수정</a>
			<a href="javascript:" onclick="visitorsBookUpDel('DEL','<c:out value='${list.visitorsBookSn}'/>');"class="btn_reply re_del">삭제</a>
			</div>
			<br>
			
			<div class="reply_write<c:out value="${list.visitorsBookSn}"/>" style="display: none;">
			
				<textarea name="content_<c:out value="${list.visitorsBookSn}"/>" title="방명록 입력" class="txtArea" style="width:100%"><c:out value="${list.visitorsBookCn}"/></textarea>
			</div>
			</c:if>
		</li>
		<c:set var="currIdx" value="${currIdx - 1}" />
		</c:forEach>
	</ul>
	</form>
</div>
<c:out value="${visitorsbookList.pageTag}" escapeXml="false"/>
