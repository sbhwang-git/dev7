<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<script>
$(document).ready(function(){
	$('#pageTitle').text("회원관리");
	$('#subContent h1').text("회원관리");
	$('#subContent p strong ').text("회원관리");
	
	
});
</script>

<!-- 오른쪽 -->
<form method="post" name="chMberListForm" id="chMberListForm" method="post">
<c:set var="club" value="${ssId }_SSclubHmpgInfo_${clubHmpgId}" />        
<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>"/>
<input type="hidden" id="srchClubYear" name="srchClubYear" value="<c:out value="${sessionScope[club].clubYear }"/>" />
<input type="hidden" id="clubHmpgId" name="clubHmpgId" value="<c:out value="${sessionScope[club].clubHmpgId }"/>" />
<input type="hidden" id="clubMberId" name="clubMberId" value="" />
<input type="hidden" id="clubMberSn" name="clubMberSn" value="N" />
<input type="hidden" id="clubConfmAt" name="clubConfmAt" value="N" />
<input type="hidden" id="mberId" name="mberId" value="" />
<input type="hidden" id="mberTy" name="mberTy" value="" />
<input type="hidden" name="insttGrad" value="<c:out value="${sysInfo.insttGrad }"/>" />

	<ul class="clubHmpg_tab">
		<li><a href="javascript:" class="clubTabBtn" data-id="Y"><strong>학급홈페이지 회원</strong></a></li> 
		<li class="on"><a href="javascript:" class="clubTabBtn" data-id="N" ><strong><c:out value="${clubSysNm}"/> 학생 회원</strong></a></li>
	</ul>
	
	<!-- 콘텐츠 -->
	<div class="BD_Top">
		  <section class="BD_total">
			<span>전체<strong>&nbsp;<c:out value="${chMberListPaging.totalCo }"/></strong>건 </span>
			 &nbsp;
			<select name="pageIndex" id="srchPaging" class="srchBox" title="페이지 목록 수를 선택해주세요.">
					<option value=10 title="10건"  <c:if test="${cbMap.pageIndex eq '10'}">selected</c:if> >10건</option>
					<option value=20 title="20건"  <c:if test="${cbMap.pageIndex eq '20'}">selected</c:if> >20건</option>
					<option value=30 title="30건"  <c:if test="${cbMap.pageIndex eq '30'}">selected</c:if> >30건</option>
					<option value=40 title="40건"  <c:if test="${cbMap.pageIndex eq '40'}">selected</c:if> >40건</option>
					<option value=50 title="50건"  <c:if test="${cbMap.pageIndex eq '50'}">selected</c:if> >50건</option>
			</select>
			&nbsp;
			<span><strong><c:out value="${chMberListPaging.currPage}"/>/<c:out value="${chMberListPaging.totalPage}"/></strong>페이지</span>
		  </section>
		  <fieldset class="BD_srch">
			    <input name="srchVal" id="srchVal" title="아이디 또는 이름 입력" class="input_w60" type="text" value="<c:out value="${cbMap.srchVal }"/>" placeholder="아이디 또는 이름 ">
				<button type="button" onclick="javascript:goSearch()" title="검색" class="btnSearch">검색</button>
		  </fieldset>
	</div>

	<div class="BD_list">
	<table class="select_tb chsTb" id="chsTb">
		<colgroup>
			<col style="width: 7%;">
			<col style="width: 12%;">
			<col style="width: 12%;">
			<col style="width: 17%;">
			<col style="width: 17%;">
			<col style="width: 35%;">
		</colgroup>
		<thead>
			<tr>
				<th class="ac">번호</th>
				<th class="ac">학년</th>
				<th class="ac">반</th>
				<th class="ac">이름</th>
				<th class="ac">아이디</th>
				<th class="ac"></th>
			</tr>
		</thead>
		<tbody class="tbody" id="mberTbody">
			<c:forEach var="mber" items="${chMberListPaging.list }" varStatus="status">
				<tr>
					<td class="ac"><c:out value="${status.count }" /></td>
					<td class="ac">
						<c:forEach var="grade" items="${gradeList }" varStatus="status">		
							<c:if test="${grade.cmmnDetailCode eq mber.clsf }"><c:out value="${grade.cmmnDetailCodeNm }"/></c:if>
						</c:forEach>
					</td>
					<td class="ac"><c:out value="${mber.dept }" /></td>
					<td class="ac"><c:out value="${mber.mberNm }" /></td>
					<td class="ac"><c:out value="${mber.mberId }" /></td>
					<td class="ac">
						<button type="button" id="insertBtn" class="btn_S btn_blue updateConfmAtBtn" data-id="insert" data-seq="<c:out value="${mber.mberId }"/>">가입</button>
						<button type="button" class='btn_S btn_green' data-seq="<c:out value="${mber.mberId}"/>" id="viewMberBtn">조회</button>
					</td>
				</tr>
			</c:forEach>
		</tbody>
	</table>
	</div>
</form>

<!-- 페이징 -->
<c:out value="${chMberListPaging.pageTag }" escapeXml="false" />
<!-- //페이징 -->

<script>
$(function(){
	
	// 회원 목록 이동 ( 학급홈페이지 회원 / 가입하지 않은 반 학생 회원)
	$(".clubTabBtn").click(function() {
		var srchMberTy = $(this).attr("data-id");
		// 반 학생 조회
		if ( srchMberTy == "N" ) {
			$("#chMberListForm").attr("action", '/<c:out value="${ctx}"/>/cb/clubHmpg/selectNoChMberList.do').submit();
			
		// 학급홈페이지 회원 조회
		} else {
			$("#chMberListForm").attr("action", '/<c:out value="${ctx}"/>/cb/clubHmpg/selectChMberList.do').submit();
		}
		
	});
	
	
});
	
	//검색
	function goSearch() {
		$("#chMberListForm").attr("action", '/<c:out value="${ctx}"/>/cb/clubHmpg/selectNoChMberList.do').submit();
	};
	
	//검색 (엔터)
	$(document).on('keydown', '#srchVal', function(key) {
		
		if (key.keyCode == 13) {
			goSearch();
		}
		
	});

	//회원 조회
	$(document).on('click','#viewMberBtn',function() {
		var clubMberData = $(this).attr("data-seq");
		
		//아이디로 조회
		$("#clubMberId").val(clubMberData);
		$('#chMberListForm').attr('action','/<c:out value="${ctx}"/>/cb/clubHmpg/selectChMberInfo.do').submit();
	});
	
	
	//가입
	$(document).on('click', '.updateConfmAtBtn', function() {
						
		$.ajax({
			type : "POST",
			datatype : "json",
			data : {
			clubMberId : $(this).attr("data-seq"), 
			clubHmpgId : $("#clubHmpgId").val() 
			},
			url : "/<c:out value='${ctx}'/>/cb/clubHmpg/insertClubMberInfo.do",
			success : function(result) {
				var result = JSON.parse(result);
				if (result.resultAt == "Y") {
					alert("완료되었습니다.");
					$('#chMberListForm').attr('action', '/<c:out value="${ctx}"/>/cb/clubHmpg/selectNoChMberList.do').submit();
							
				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}

			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	});
	
</script>