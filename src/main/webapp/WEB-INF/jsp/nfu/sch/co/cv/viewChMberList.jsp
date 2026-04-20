<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<style>
.search_input{float:right}
</style>
                <!-- 오른쪽 -->
<form method="post" name="chMberForm" id="chMberForm" method="post">
	<input type="hidden" name="sysId" value="<c:out value="${ctx }"/>" /> 
	<input type="hidden" name="clasHmpgId" value="<c:out value="${clasHmpgId}"/>" />
	<input type="hidden" name="srchClasYear" value="<c:out value="${srchClasYear}"/>" />

	<!-- 콘텐츠 -->
	<h6 class="tit2 mgt20">학급홈페이지 회원 목록</h6>
	<div class="BD_Top">
	 <fieldset class="BD_srch">
			<div class="search_input">
				<input name="srchVal" id="srchMberVal" title="아이디 또는 이름 입력" class="txt" type="text" value="<c:out value="${cvMap.srchVal }"/>" onkeyup="onSearchContent()" placeholder="아이디 또는 이름 ">
				<button type="button" id="srchBtn" onclick="javascript:srchMber()" title="검색" class="btn_M btn_dark srchBtn">검색</button>
			</div>
	</fieldset>
	</div>
	
	<div class="BD_list">
	<table class="chsTb" id="chsTb">
		<colgroup>
			<col style="width: 15%;">
			<col style="width: 35%;">
			<col style="width: 20%;">
			<col style="width: 25%;">

		</colgroup>
		<thead>
			<tr>
				<th class="ac">번호</th>
				<th class="ac">아이디</th>
				<th class="ac">이름</th>
				<th class="ac">권한</th>

			</tr>
		</thead>
		<tbody class="chsTbody" id="chsTbody">
			<c:forEach var="mber" items="${chMberListPaging.list  }"
				varStatus="status">
				<c:set var="currIdx" value="${chMberListPaging.maxIdx }" />
				<tr>
					<td><c:out value="${status.count}" /></td>
					<td><c:out value="${mber.mberId }" /></td>
					<td><c:out value="${mber.mberNm }" /></td>
					<td><c:out value="${mber.mberTy }" /></td>
					<td>
						<button type="button" class="btn_S btn_blue chMberBtn" data-seq="<c:out value="${mber.mberSeq }"/>" data-id="<c:out value="${mber.mberId }"/>" id="chMberBtn"><span>선택</span></button>
					</td>
				</tr>
				<c:set var="currIdx" value="${currIdx-1 }" />
			</c:forEach>
		</tbody>
	</table>
	</div>

	<div class="ar mgt10">
		<button class="btn btn_dark" id="closeMberListBtn" type="button">회원목록 닫기</button>
	</div>

</form>

<!-- 페이징 -->
<c:out value="${chMberListPaging.pageTag }" escapeXml="false" />
<!-- //페이징 -->

<script>

$(function(){
	
	//검색 ( 엔터 )
	$('#srchMberVal').keypress(function(event){
	    
		if ( event.which == 13 ) {
			 srchMber();
			 return false;
	    }
	    
	});
	
	//선택
	$(".chMberBtn").click(function(){
		var mberId = $(this).attr("data-id");
		var mberSn = $(this).attr("data-seq");
		$("#clasMberId").val(mberId);
		$("#clasMberSn").val(mberSn);
	});
});


//회원검색
function srchMber(){
	
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data :  {
	    clasHmpgId : $("#clasHmpgId").val()
	  ,clasConfmAt : "Y"
	      ,srchVal : $("#srchMberVal").val()
	      ,sysId   : $("#sysId").val()
	    },
	     url : "/<c:out value="${ctx}"/>/cv/clashmpg/selectSrchMberList.do",
	 success : function(result){
		 		$(".viewMberListDiv").html(result);
			   
	  },
	  error  : function(data) {   
			   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	  }
	});
	
}

function goPaging(num){
	
	$.ajax({  
	    type : "POST",
	datatype : "json",
	    data :  {
	    			clasHmpgId : $("#clasHmpgId").val(),
	    			srchConfmAt : "Y",
	    			sysId : $("#sysId").val(),
	    			currPage : num
	    },
	     url : "/<c:out value="${ctx}"/>/cv/clashmpg/selectSrchMberList.do",
	 success : function(result){
		 		$(".viewMberListDiv").html(result);
			   
	  },
	  error  : function(data) {   
			   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	  }
	});
	
}

//닫기
$(document).on('click','#closeMberListBtn',function(){
	 $(".viewMberListDiv").html('');
});
</script>
