<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!-- 오른쪽 -->
<form method="post" name="mberInsttForm" id="mberInsttForm" method="post">
	<input type="hidden" name="sysId" value="<c:out value="${mbMap.sysId }"/>" />
	
	<!-- 콘텐츠 -->
	<h6 class="tit2 mgt20">
		<strong><c:out value="${mbMap.mberNm}" />&nbsp;&nbsp;소속목록</strong>
	</h6>

	<div class="top_box">
		<section class="boardTop">
			<p class="board-total">
				 <span>
				  <input name="inpSrchwrd" id="inpSrchwrd" title="아이디 또는 이름 입력" class="input_200" value="<c:out value="${mbMap.inpSrchwrd }"/>" placeholder="기관명 또는 기관코드 입력">
				  <button type="button" onclick="javascript:goInsttSearch()" title="검색" class="btnSearch">검색</button>
			</p>
			 <fieldset class="board-srch">
			 	<button class="btn btn_dark" id="closeBtn" type="button">닫기</button>
			 </fieldset>
		</section>
	</div>

	<table class="basic_tb chsTb" id="chsTb">
		<colgroup>
			<col style="width: 10%;">
			<col style="width: 25%;">
			<col style="width: 25%;">
			<col style="width: 20%;">
			<col style="width: 20%;">
		</colgroup>
		<thead>
			<tr>
				<th class="ac">번호</th>
				<th class="ac">기관명</th>
				<th class="ac">기관코드</th>
				<th class="ac">회원구분</th>
				<th class="ac">승인일</th>
			</tr>
		</thead>
		<tbody class="chsTbody" id="chsTbody">
			<c:forEach var="mber" items="${mberList }" varStatus="status">
				<tr>
					<td class="ac"><c:out value="${status.count }" /></td>
					<td class="al"><strong><c:out value="${mber.insttNm }" /></strong></td>
					<td class="ac"><c:out value="${mber.insttCode }" /></td>
					<td class="ac">
						<c:forEach var="mberTy" items="${memberType}">
							<c:if test="${mber.mberTy eq mberTy.cmmnDetailCode}"><strong><c:out value="${mberTy.cmmnDetailCodeNm}"/></strong></c:if>													
						</c:forEach>
					</td>
					<td class="ac"><c:out value="${mber.confmDate }" /></td>
				</tr>
			</c:forEach>
		</tbody>
	</table>

</form>

<script type="text/javascript">

//검색
function goInsttSearch(){
	
	var inpSrchwrd = $("#inpSrchwrd").val();
	
	if ( inpSrchwrd == "") {
		 alert("검색어를 입력해주세요.");
		 $("#inpSrchwrd").focus();
		 return;
	}
	
	$('#selectInfoDiv').bPopup().close();
	
	//검색 ajax
	srchMberInstt();

};

//검색 ajax
function srchMberInstt(){
	
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data :  $("#mberInsttForm").serialize(),
	     url : "/apple/mm/mber/selectMberInstt.do",
	 success : function(data){
		 
		 	$('#selectInfoDivCnt').html(data);
			
			$('#selectInfoDiv').bPopup({
				modalClose : false,
				opacity : 0.6,
				position:[230, 60]
			});
			   
	  },
	  error  : function(data) {   
			   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	  }
	});
};

//닫기
$(document).on('click','#closeBtn',function(){
	$('#selectInfoDiv').bPopup().close();
});

</script>