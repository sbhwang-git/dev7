<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script src="/js/sch/fileUpload.js"></script>
<link href="/css/sch/com/jquery/jquery-confirm.min.css" rel="stylesheet">
<style type="text/css">
.srchBtn { position:absolute; right:0; top:0; width:30px; height:28px; font-size:0; background:url('/images/sch/ap/btnSrch.gif') no-repeat;}
</style>

<h4 class="tit1">콘텐츠 삭제 목록</h4>
<form id="cntntsSrchForm" method="post" enctype="multipart/form-data">
<input type="hidden" name="sysId" id="sysId" value="${getMap.sysId}" />
<input type="hidden" name="cntntsId" id="cntntsId" value="" />
<input type="hidden" name="cntntsNm" id="cntntsNm" value="" />
<input type="hidden" name="pageIndex" id="pageIndex" value="<c:out value="${getMap.pageIndex}"/>" />
<div class="top_box">
	<section class="boardTop">
		<p class="board-total">
			<span>전체 <strong class="pc_blue"><c:out value="${cntntsListPaging.totalCoComma}"/> </strong>건</span>
			<strong class="pc_blue"><c:out value="${cntntsListPaging.currPage}"/></strong>/<c:out value="${cntntsListPaging.totalPage}"/> 페이지</span>
			&nbsp;&nbsp;
			<select name="srchPaging" id="srchPaging" class="" title="페이지 목록 수를 선택해주세요.">
				<option value=10 title="10" <c:if test="${getMap.pageIndex eq '10' }">selected</c:if>>10건</option>
				<option value=20 title="20" <c:if test="${getMap.pageIndex eq '20' }">selected</c:if>>20건</option>
				<option value=30 title="30" <c:if test="${getMap.pageIndex eq '30' }">selected</c:if>>30건</option>
				<option value=40 title="40" <c:if test="${getMap.pageIndex eq '40' }">selected</c:if>>40건</option>
				<option value=50 title="50" <c:if test="${getMap.pageIndex eq '50' }">selected</c:if>>50건</option>
			</select>
			&nbsp;&nbsp;
			<input name="beginDt" title="시작일" id="beginDt" type="text" maxlength="10" value="<c:out value="${getMap.beginDt}"/>" readonly>
			<img alt="" src="/images/sch/btn_calendar.png"> ~
			<input name="endDt" title="종료일" id="endDt" type="text" maxlength="10" value="<c:out value="${getMap.endDt}"/>" readonly>
			<img alt="" src="/images/sch/btn_calendar.png">
			&nbsp;&nbsp;
			<input type="text" class="txt" name="srchTxtCntnts" title="콘텐츠 입력" value="<c:out value="${srchTxtCntnts}"/>" style=" margin-right: 35px;" placeholder="콘텐츠 이름 입력">
			<button type="button" onclick="javascript:goSearch()" title="검색" class="btn btn_green srchBtn">검색</button>
		</p>
		<fieldset class="board-srch">
			<c:if test="${getMap.author ne null }">
	    		<button type="button" class="btn btn_dark" id="back">홈페이지 목록</button> 
	   		</c:if>
		</fieldset>
	</section>						
</div>
</form>

<table class="select_tb mgt20">
	<colgroup>
		<col style="width: 5%;">
 		<col style="width: 15%;">
        <col style="width: 10%;">
        <col style="width: *%;">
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
			<th class="ac">미리보기</th>
			<th class="ac">삭제일</th>
			<th class="ac">복원</th>
		</tr>
	</thead>
	<tbody>
		<c:set var="currIdx" value="${cntntsListPaging.maxIdx}" />
		<c:forEach items="${cntntsListPaging.list}" var="cntntsList">
			<tr class="ac">
				<td class="ac"><c:out value="${currIdx}"/></td>
				<td><c:out value="${cntntsList.sysNm}"/></td>
				<td class="ac"><c:out value="${cntntsList.cntntsId}"/></td>
				<td class="ac"><c:out value="${cntntsList.cntntsNm}"/></td>
				<td class="ac">
					<a class="btn_M btn_green" href="#preview" onclick="javascript:cntntsPreview('<c:out value="${cntntsList.cntntsId}"/>')">미리보기</a>
				</td>
				<td class="ac"><c:out value="${cntntsList.updtDt}"/></td>
				<td class="ac"><a class="btn_M btn_yellow cntntsRestore" href="#info" data-nm="<c:out value="${cntntsList.cntntsNm}"/>" data-id="<c:out value="${cntntsList.cntntsId}"/>">복원</a></td>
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

$(function(){
	//홈페이지목록으로 돌아가기
	$("#back").on("click",function(){
		$("#cntntsSrchForm").attr("action","/apple/cm/cntnts/selectHistSmList.do").submit();	
	});
}) 
	
//검색
function goSearch() {
	var forms = document.cntntsSrchForm;
	if ($("#beginDt").val() > $("#endDt").val()) {
		alert("기간을 잘못설정하였습니다.");
		return;
	}
	
	//페이지 목록 수 설정
	var index_val = $("#srchPaging option:selected").val();
	$("#pageIndex").val(index_val);
	
	//기관 코드 설정
	$("#cntntsSrchForm").attr("action", "/apple/cm/cntnts/selectHistList.do").submit();
}

// 홈페이지 검색 (엔터)
$(document).on("keydown", "input[name='srchTxtCntnts']", function(key){
    if (key.keyCode == 13) {
    	var forms = document.cntntsSrchForm;
    	if ($("#beginDt").val() > $("#endDt").val()) {
    		alert("기간을 잘못설정하였습니다.");
    		return;
    	}
    	
    	//페이지 목록 수 설정
    	var index_val = $("#srchPaging option:selected").val();
    	$("#pageIndex").val(index_val);
    	
    	$("#cntntsSrchForm").attr("action", "/apple/cm/cntnts/selectHistList.do").submit();
    }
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
			if (data !=  null) {
				$.confirm({
					title : '<h3 class="tit1">콘텐츠 미리보기<h3>',                                  
					boxWidth : '40%',
					useBootstrap : false,
					content : data,
	 				buttons : {
						close : {
							text: '닫기',
							btnClass: 'btn-dark popClose'
						}
					},
				})
			} else {
				alert("미리보기를 실패하셨습니다.");
			}
		},
		error : function(data) {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}		
	});	
}




// 복구
$(document).on("click", ".cntntsRestore", function(){
	
	var url ="/apple/cm/cntnts/restoreCntntsInfo.do"
	var cntntsId = $(this).attr("data-id");
	var cntntsNm = $(this).attr("data-nm");
	$("#cntntsId").val(cntntsId);
	$("#cntntsNm").val(cntntsNm);
	var formDataObj = new Object();
	
	//html5 지원 여부 파악
	var formData = "";
	var formDataSize = 0;
	if (fn_html5Support() && fn_FormDataSupport("cntntsSrchForm")) {
		 // 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
		formData = new FormData($("#cntntsSrchForm")[0]);
		 
		for (key in formDataObj) {
			formData.append("file", formDataObj[key]);
			formDataSize += 1;
		}
	} else {
		formData = $("#cntntsSrchForm").serialize();
	}
	
	if(formDataSize == 0){
		formData = null;
	}
	
	
    if (fn_html5Support() && fn_FormDataSupport("cntntsSrchForm")) {
		$("#cntntsSrchForm").ajaxSubmit({
			formData : formData,
			url : url,
			dataType: "json",
			cache: false,
            contentType: false,
            processData: false,
            forceSync: false,
            success : function(data){
            	if (data > 0) {
    				alert("복구되었습니다.");
    			} else {
    				alert("복구에 실패하였습니다.");
    			}
    			
    			$("#cntntsSrchForm").attr("action", "/apple/cm/cntnts/selectHistList.do").submit();		
    		},
    		error : function(data){
    			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
    		}
		});
	}else{
		$("#cntntsSrchForm").ajaxForm({
			formData : formData,
			url : url,
			dataType: "json",
			cache: false,
            contentType: false,
            processData: false,
            forceSync: false,
            success : function(data){
            	if (data > 0) {
    				alert("복구되었습니다.");
    			} else {
    				alert("복구에 실패하였습니다.");
    			}
    			
    			$("#cntntsSrchForm").attr("action", "/apple/cm/cntnts/selectHistList.do").submit();		
    		},
    		error : function(data){
    			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
    		}
		}).submit();
	}
	
	
});

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
// 	var cntntsId = $(this).attr("data-id");
	
// 	$.ajax({
// 		type : "post",
// 		url : "/apple/cm/cntnts/restoreCntntsInfo.do",
// 		data : { 
// 			cntntsId : cntntsId,
// 			sysId : $("#sysId").val()
// 		},
// 		success : function(data) {
// 			if (data > 0) {
// 				alert("복구되었습니다.");
// 			} else {
// 				alert("복구에 실패하였습니다.");
// 			}
// 			$("#cntntsSrchForm").attr("action","/apple/cm/cntnts/selectHistList.do").submit();	
// // 			location.href = "/apple/cm/cntnts/selectHistList.do";
// 		},
// 		error : function(data) {
// 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
// 		}		
// 	});	
// });
</script>