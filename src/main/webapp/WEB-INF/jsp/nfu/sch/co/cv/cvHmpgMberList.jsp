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
<c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />        
<input type="hidden" name="sysId" value="<c:out value="${ctx }"/>"/>
<input type="hidden" name="srchClasYear" value="<c:out value="${sessionScope[clas].clasYear }"/>" />
<input type="hidden" name="clasHmpgId" id ="clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />
<input type="hidden" id="clasMberSn" name="clasMberSn" value="" />
<input type="hidden" id="clasMberId" name="clasMberId" value="" />
<input type="hidden" id="clasConfmAt" name="clasConfmAt" value="" />
<input type="hidden" id="mberId" name="mberId" value="" />
<input type="hidden" id="mberTy" name="mberTy" value="" />
<input type="hidden" name="insttGrad" value="<c:out value="${sysInfo.insttGrad }"/>" />
<input type="hidden" name="insttCode" id="insttCode" value="<c:out value="${sysInfo.insttCode }"/>" />

	<ul class="clasHmpg_tab">
		<li style="width:33%;" class="on"><a href="javascript:" class="clasTabBtn" data-id="Y"><strong>학급홈페이지 회원</strong></a></li> 
		<li style="width:33%;"><a href="javascript:" class="clasTabBtn" data-id="N" ><strong>우리학교 학생 회원</strong></strong></a></li>
		<li style="width:33%;"><a href="javascript:" class="clasTabBtn" data-id="P" ><strong>우리학교 학부모 회원</strong></strong></a></li>
	</ul>
	
	<!-- 콘텐츠 -->
	<div class="BD_Top">
		<section class="BD_total">
				<span>전체<strong>&nbsp;<c:out value="${chMberListPaging.totalCo }"/></strong>건 </span>
				 &nbsp;
				<select name="pageIndex" id="srchPaging" class="srchBox" title="페이지 목록 수를 선택해주세요.">
						<option value=10 title="10건"  <c:if test="${cvMap.pageIndex eq '10'}">selected</c:if> >10건</option>
						<option value=20 title="20건"  <c:if test="${cvMap.pageIndex eq '20'}">selected</c:if> >20건</option>
						<option value=30 title="30건"  <c:if test="${cvMap.pageIndex eq '30'}">selected</c:if> >30건</option>
						<option value=40 title="40건"  <c:if test="${cvMap.pageIndex eq '40'}">selected</c:if> >40건</option>
						<option value=50 title="50건"  <c:if test="${cvMap.pageIndex eq '50'}">selected</c:if> >50건</option>
				</select>
				&nbsp;
				<span><strong><c:out value="${chMberListPaging.currPage}"/>/<c:out value="${chMberListPaging.totalPage}"/></strong>페이지</span>
			  	&nbsp;<strong>승인여부</strong>&nbsp;
				<select name="srchConfmAt" id="srchConfmAt" class="srchConfmAt" title="승인여부를 선택해주세요">
					<option value=""  title="전체" <c:if test="${cvMap.srchConfmAt eq ''}">selected</c:if>>전체</option>
					<option value="Y" title="승인완료" <c:if test="${cvMap.srchConfmAt eq 'Y'}">selected</c:if>>승인완료</option>
					<option value="N" title="승인대기" <c:if test="${cvMap.srchConfmAt eq 'N'}">selected</c:if>>승인대기</option>
				</select>
				&nbsp;&nbsp;
		</section>
		<fieldset class="BD_srch">
		    <input name="srchVal" id="srchVal" title="아이디 또는 이름 입력" class="input_w60" type="text" value="<c:out value="${cvMap.srchVal }"/>" placeholder="아이디 또는 이름 ">
			<button type="button" onclick="javascript:goSearch()" title="검색" class="btnSearch">검색</button>
		</fieldset>
		
	</div>

	<div class="BD_list">
	<table class="select_tb chsTb" id="chsTb">
		<colgroup>
			<col style="width: 5%;">
			<col style="width: 15%;">
			<col style="width: 15%;">
			<col style="width: 10%;">
			<col style="width: 10%;">
			<col style="width: 20%;">
			<col style="width: 20%;">
		</colgroup>
		<thead>
			<tr>
				<th class="ac">번호</th>
				<th class="ac">아이디</th>
				<th class="ac">이름</th>
				<th class="ac">구분</th>
				<th class="ac" colspan='2'>승인여부</th>
				<th class="ac"></th>
			</tr>
		</thead>
		<tbody class="tbody" id="mberTbody">
			<c:forEach var="mber" items="${chMberListPaging.list }" varStatus="status">
				<tr>
					<td class="ac"><c:out value="${status.count }" /></td>
					<td class="ac"><c:out value="${mber.mberId }" /></td>
					<td class="ac"><c:out value="${mber.mberNm }" /></td>
					<td class="ac">
					<c:choose>
						<c:when test="${mber.mberTy eq '2'}">
						일반
						</c:when>
						<c:when test="${mber.mberTy eq '3'}">
						직원
						</c:when>
						<c:when test="${mber.mberTy eq '5'}">
						학생
						</c:when>
						<c:when test="${mber.mberTy eq '6'}">
						학부모
						</c:when>
						<c:when test="${mber.mberTy eq '7'}">
						졸업생
						</c:when>
						<c:when test="${mber.mberTy eq '8'}">
						교사
						</c:when>
					</c:choose>
					</td>
					
					<td class="ac">
						<c:choose>
							<c:when test="${mber.clasConfmAt eq 'Y' }"><strong>승인완료</strong></c:when>
							<c:when test="${mber.clasConfmAt eq 'N' }"><strong>승인대기</strong></c:when>
							<c:otherwise><strong>가입대기</strong></c:otherwise>
						</c:choose>
					</td>
					<td class="ac">
						<c:choose>
							<c:when test="${mber.clasConfmAt eq 'Y' }">
								<button type="button" id="canclConfmAtBtn" class="btn_S btn_red updateConfmAtBtn" data-id="cancl" data-seq="<c:out value="${mber.clasMberSn }"/>">승인취소</button>
							</c:when>
							<c:otherwise>
								<button type="button" id="confmConfmAtBtn" class="btn_S btn_yellow updateConfmAtBtn" data-id="confm" data-seq="<c:out value="${mber.clasMberSn }"/>">승인</button>&nbsp;
		                        <button type="button" id="rejectConfmAtBtn" class="btn_S btn_red updateConfmAtBtn" data-id="reject" data-seq="<c:out value="${mber.clasMberSn }"/>">거부</button>
							</c:otherwise>
						</c:choose>
					</td>
					<td class="ac">
					 <c:choose>
					 	<c:when test="${!empty mber.clasConfmAt }">
					 		<c:set var="mberData" value="${mber.clasMberSn }"/>
					 	</c:when>
					 	<c:otherwise>
					 		<c:set var="mberData" value="${mber.mberId }"/>
					 	</c:otherwise>
					 </c:choose>
						<button type="button" class='btn_S btn_green' data-id="<c:out value="${mber.clasConfmAt}"/>" data-seq="<c:out value="${mberData}"/>" id="viewMberBtn">조회</button>
						<c:if test="${sysInfo.insttGrad eq 'elesch' && empty mber.clasAuthorTy && mber.mberTy eq '5' }">
							<button type="button" class='btn_S btn_red' data-id="<c:out value="${mber.mberId}" />" data-seq="<c:out value="${mberData}"/>"
								 data-ty="<c:out value="${mber.mberTy }"/>" id="initPwdBtn">비밀번호초기화</button>
						</c:if>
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
	
	// 회원 목록 이동 ( 학급홈페이지 회원 / 가입하지 않은 반 학생 회원 / 가입하지 않은 학부모 회원)
	$(".clasTabBtn").click(function() {
		var srchMberTy = $(this).attr("data-id");
		// 반 학생 조회
		if ( srchMberTy == "N" ) {
			$("#chMberListForm").attr("action", '/<c:out value="${ctx}"/>/cv/clashmpg/selectNoChMberList.do').submit();
		// 반 학부모 조회
		} else if (srchMberTy == "P" ) {
			$("#chMberListForm").attr("action", '/<c:out value="${ctx}"/>/cv/clashmpg/selectNoChPaMberList.do').submit();	
		// 학급홈페이지 회원 조회
		} else {
			$("#chMberListForm").attr("action", '/<c:out value="${ctx}"/>/cv/clashmpg/selectChMberList.do').submit();
		}
		
	});
	
	
});
	
	//검색
	function goSearch() {
		$("#chMberListForm").attr("action", '/<c:out value="${ctx}"/>/cv/clashmpg/selectChMberList.do').submit();
	};
	
	//검색 (엔터)
	$(document).on('keydown', '#srchVal', function(key) {
		
		if (key.keyCode == 13) {
			goSearch();
		}
		
	});

	//승인여부 업데이트
	$(document).on('click', '.updateConfmAtBtn', function() {
						
		var actVal = $(this).attr("data-id");
		var mberSn = $(this).attr("data-seq");
		var url = "";
		
		var clasHmpgId = $("#clasHmpgId").val();
		var insttCode = $("#insttCode").val();
		
		//승인취소
		if ( actVal == 'cancl') {
			 if(!confirm("승인을 취소하시겠습니까?")) return;
			 data = { clasConfmAt : "N", clasMberSn : mberSn,clasHmpgId : clasHmpgId ,insttCode:insttCode};
			 url = "/<c:out value="${ctx}"/>/cv/clashmpg/updateChmConfmAtInfo.do";

		//승인거부
	    } else if (actVal == 'reject') {
	    	if(!confirm("승인을 거부하시겠습니까?")) return;
	    	data = { clasMberSn : mberSn,  clasHmpgId : clasHmpgId, insttCode:insttCode};
			 url = "/<c:out value="${ctx}"/>/cv/clashmpg/deleteChMberInfo.do";
		
		} else {
			 if(!confirm("해당 회원을 승인시키겠습니까?")) return;
			 data = { clasConfmAt : "Y", clasMberSn : mberSn ,clasHmpgId : clasHmpgId, insttCode:insttCode};
			 url = "/<c:out value="${ctx}"/>/cv/clashmpg/updateChmConfmAtInfo.do";
		}
		
		$.ajax({
			type : "POST",
			datatype : "json",
			data : data,
			url : url,
			success : function(result) {

				var result = JSON.parse(result);
				if (result.resultAt == "Y") {
					alert("완료되었습니다.");
					$('#chMberListForm').attr('action', '/<c:out value="${ctx}"/>/cv/clashmpg/selectChMberList.do').submit();
							
				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}

			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	});
						
	//회원 조회
	$(document).on('click','#viewMberBtn',function() {
		var clasConfmAt = $(this).attr("data-id");
		var clasMberData = $(this).attr("data-seq");
		
		//가입여부 체크
		if ( clasConfmAt != "" ) {
			 
				//학급회원번호로 조회
				 $("#clasMberSn").val(clasMberData);	 
				
		} else {
			 //아이디로 조회
			 $("#clasMberId").val(clasMberData);
		}
		
		$("#clasConfmAt").val(clasConfmAt);		
		$('#chMberListForm').attr('action','/<c:out value="${ctx}"/>/cv/clashmpg/selectChMberInfo.do').submit();
	});
	
	//비밀번호초기화
	$(document).on('click', '#initPwdBtn', function() {
		$("#mberId").val($(this).attr("data-id"));
		$("#mberTy").val($(this).attr("data-ty"));
		
		if(!confirm("학교홈페이지는 통합로그인과 연계되어 있어 \n학교홈페이지에서 비밀번호 변경 시 연계되어 있는\n모든 홈페이지의 비밀번호도 함께 변경됨을 \n학생에게 안내하시기 바랍니다. ")) return;
		
		$.ajax({
			type : "post",
			url : '/<c:out value="${ctx }"/>/cv/clashmpg/initPwd.do',
			data : $("#chMberListForm").serialize(),
			dataType: "json",
			success : function(response, status, xhr) {
				var result	= response.result_code;
				
				if (result == '1') {
					alert("비밀번호 초기화가 완료되었습니다.\n초기화된 비민번호는 아이디와 동일합니다.");
							
				} else {
					alert("해당 사용자의 비밀번호가 초기화 중 오류가 발생되었습니다.");
				}
			}
		});
	})
</script>