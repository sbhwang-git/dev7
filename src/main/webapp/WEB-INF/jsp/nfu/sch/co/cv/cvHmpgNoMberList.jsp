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
<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>"/>
<input type="hidden" id="srchClasYear" name="srchClasYear" value="<c:out value="${sessionScope[clas].clasYear }"/>" />
<input type="hidden" id="clasHmpgId" name="clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />
<input type="hidden" id="clasMberId" name="clasMberId" value="" />
<input type="hidden" id="clasMberSn" name="clasMberSn" value="N" />
<input type="hidden" id="clasConfmAt" name="clasConfmAt" value="N" />
<input type="hidden" id="mberId" name="mberId" value="" />
<input type="hidden" id="mberTy" name="mberTy" value="" />
<input type="hidden" name="insttGrad" value="<c:out value="${sysInfo.insttGrad }"/>" />

	<ul class="clasHmpg_tab">
		<li style="width:33%;"><a href="javascript:" class="clasTabBtn" data-id="Y"><strong>학급홈페이지 회원</strong></a></li> 
		<li style="width:33%;" class="on"><a href="javascript:" class="clasTabBtn" data-id="N" ><strong>우리학교 학생 회원</strong></a></li>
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
		  </section>
		  <fieldset class="BD_srch">
			    <input name="srchVal" id="srchVal" title="아이디 또는 이름 입력" class="input_w60" type="text" value="<c:out value="${cvMap.srchVal }"/>" placeholder="아이디 또는 이름 ">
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
							<c:if test="${grade.clasGradeCode eq mber.clsf }">
							<c:choose>
								<c:when test="${fn:contains(mber.clsf, 'c')}">
									<c:choose>
										<c:when test="${fn:contains(mber.clsf, '08')}">
											<c:set var="gradeCode" value="${mber.clasGroupClass} - ${fn:replace(fn:replace(mber.clsf,'c08',''),'c',',')}"/>
										</c:when>
										<c:otherwise>
											<c:set var="gradeCode" value="${fn:replace(mber.clsf,'c',',')}"/>
										</c:otherwise>
									</c:choose>
									<span>${gradeCode}&nbsp;학년</span>
								</c:when>
								<c:otherwise>
									<c:choose>
										<c:when test="${grade.clasGradeCode eq '00'}">유치원</c:when>
										<c:when test="${grade.clasGradeCode eq '07'}">특수학급</c:when>
										<c:when test="${grade.clasGradeCode eq '201'}">유치원</c:when>
		                     			<c:when test="${grade.clasGradeCode eq '202'}">초등학교</c:when>
		                     			<c:when test="${grade.clasGradeCode eq '203'}">중학교</c:when>
		                     			<c:when test="${grade.clasGradeCode eq '204'}">고등학교</c:when>
		                     			<c:when test="${grade.clasGradeCode eq '205'}">전공과</c:when>
		                     			<c:otherwise>
		                     				<c:out value="${fn:replace(grade.clasGradeCode,'0','') }"/>&nbsp;학년
		                     			</c:otherwise>
									</c:choose>	
								</c:otherwise>
							</c:choose>
							</c:if>
						</c:forEach>
					</td>
					<td class="ac"><c:out value="${mber.dept }" /></td>
					<td class="ac"><c:out value="${mber.mberNm }" /></td>
					<td class="ac"><c:out value="${mber.mberId }" /></td>
					<td class="ac">
						<button type="button" id="insertBtn" class="btn_S btn_blue updateConfmAtBtn" data-id="insert" data-seq="<c:out value="${mber.mberId }"/>">가입</button>
<%-- 						<button type="button" class='btn_S btn_green' data-seq="<c:out value="${mber.mberId}"/>" id="viewMberBtn">조회</button> --%>
<%-- 						<c:if test="${sysInfo.insttGrad eq 'elesch' && mber.mberTy eq '5' }">
							<button type="button" class='btn_S btn_red' data-id="<c:out value="${mber.mberId}" />" data-seq="<c:out value="${mber.mberId}"/>" data-ty="<c:out value="${mber.mberTy}"/>" id="initPwdBtn">비밀번호초기화</button>
						</c:if> --%>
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
		$("#chMberListForm").attr("action", '/<c:out value="${ctx}"/>/cv/clashmpg/selectNoChMberList.do').submit();
	};
	
	//검색 (엔터)
	$(document).on('keydown', '#srchVal', function(key) {
		
		if (key.keyCode == 13) {
			goSearch();
		}
		
	});

	//회원 조회
	$(document).on('click','#viewMberBtn',function() {
		var clasMberData = $(this).attr("data-seq");
		
		//아이디로 조회
		$("#clasMberId").val(clasMberData);
		$('#chMberListForm').attr('action','/<c:out value="${ctx}"/>/cv/clashmpg/selectChMberInfo.do').submit();
	});
	
	
	//가입
	$(document).on('click', '.updateConfmAtBtn', function() {
						
		$.ajax({
			type : "POST",
			datatype : "json",
			data : {
			clasMberId : $(this).attr("data-seq"), 
			clasHmpgId : $("#clasHmpgId").val() 
			},
			url : "/<c:out value='${ctx}'/>/cv/clashmpg/insertClasMberInfo.do",
			success : function(result) {

				var result = JSON.parse(result);
				if (result.resultAt == "Y") {
					alert("완료되었습니다.");
					$('#chMberListForm').attr('action', '/<c:out value="${ctx}"/>/cv/clashmpg/selectNoChMberList.do').submit();
							
				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}

			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	});
	
	//비밀번호  초기화 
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
	});
</script>