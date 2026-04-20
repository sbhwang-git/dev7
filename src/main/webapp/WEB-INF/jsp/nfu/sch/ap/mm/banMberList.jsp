<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<style type="text/css">
.select_tb td, th { text-align: center !important; }
.backBtn { text-align: center !important; }
.mber{ width:48%; float:right; height:100%; }
.give{ width:48%; height:100%; float:left; }
.authorList{ width:100%;} 
.ajaxTb{ height:1000px;overflow:auto; }
.srchBtn{ padding-top: 2px; }     
</style>

<script type="text/javascript">
	$(document).ready(function() {
		$('.authorList').hide();
		
		if($("#mberTy").val() == 5){
			addClsfList("clasCode");
			$(".clas").show();
		}else{
			$(".clas").hide();
		}
		
		if("${mbMap.clsf}" != ""){
			addClasList("${mbMap.clsf}");
		}
		
		$("#clsf").change(function () {
			if($(this).val() != ""){
				addClasList($(this).val());
			}
		})
		
		$("#mberTy").change(function () {
			if($(this).val()==5){
				addClsfList("clasCode");
				$(".clas").show();
			}else{
				$("#clsf").val("");
				$("#dept").val("");
				$(".clas").hide();
			}
		})
		
	});
	
	
	
</script>
<div id="mssageDiv" class="Pstyle" style=" width: 40%; height: 50%; background-color: #f7f8fc">
	<div id="mssageDivCnt"></div>
</div>

<div class="mber_box">
	<h4 class="tit1">
		<strong><c:out value="${mbMap.sysNm }" /></strong> &nbsp;&nbsp;회원 목록
	</h4>
	<div class="top_box">
		<form id="mberListForm" name="mberListForm" method="post" target="_self">
			<input type="hidden" name="sysId" id="sysId" value="<c:out value="${mbMap.sysId }"/>" />
			<input type="hidden" name="sysNm" id="sysNm" value="<c:out value="${mbMap.sysNm }"/>" />
			<input type="hidden" name="mberId" id="mberId" value="" />
			<input type="hidden" name="insttCode" id="insttCode" value="" />
			<input type="hidden" name="mberNm" id="mberNm" value="" />
			<section class="boardTop">
				<p class="board-total">
					<span>전체<strong><c:out value="${banMberListPaging.totalCo }" /></strong>명</span> &nbsp;&nbsp;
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
					<span>
						<strong>
							<c:out value="${banMberListPaging.currPage}" />/<c:out	value="${banMberListPaging.totalPage}" />
						</strong>
						페이지
					</span>
<%-- 					<input name="inpSrchwrd" id="inpSrchwrd" title="검색단어" class="input_200" type="text" value="<c:out value="${mbMap.inpSrchwrd }"/>" placeholder="기관명, 이름, 아이디 입력"> --%>
<%-- 					<button type="button" id="btnSrch" title="검색" class="btnSearch">검색</button> --%>
				</p>
				<fieldset class="board-srch">
					<div class="sele">
						<span><button id="btnMberList" class="btn_M btn_dark" type="button">회원 목록</button></span>

					</div>
				</fieldset>
				<!-- //게시판 검색 -->
			</section>
		</form>
	</div>
	<form id="mberListViewForm" name="mberListViewForm" method="post" target="_self">
		<input type="hidden" name="msgMber" id="msgMber" value="" />
		<input type="hidden" name="sysId" value="<c:out value="${mbMap.sysId }"/>" /> <input type="hidden" name="sysNm" value="<c:out value="${mbMap.sysNm }"/>" />
		<!-- 셀렉트table -->
		<table class="select_tb mberList">
			<colgroup>
				<col style="width: 5%;">
				<col style="width: 15%;">
				<col style="width: 10%;">
				<col style="width: 15%;">
				<col style="width: 10%;">
				<col style="width: 30%;">
				<col style="width: 15%;">
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>차단 대상 ID</th>
					<th>이름</th>
					<th>차단일</th>
					<th>차단자 ID</th>
					<th>차단사유</th>
					<th></th>
				</tr>
			</thead>
			<tbody id="mberListBody">
				<c:set var="currIdx" value="${banMberListPaging.maxIdx }" />
				<c:forEach varStatus="status" var="banMberList" items="${banMberListPaging.list}">
					<tr>
						<td><c:out value="${status.count}" /></td>
						<td>
							<c:choose>
								<c:when test="${fn:contains(banMberList.banId,'MC0G')}">
									본인인증
								</c:when>
								<c:otherwise>
									<c:out value="${banMberList.banId}" />
								</c:otherwise>
							</c:choose>
						</td>
						<td><c:out value="${banMberList.banNm}" /></td>
						<td><c:out value="${banMberList.regDt}" /></td>
						<td><c:out value="${banMberList.regId}" /></td>
						<td><c:out value="${banMberList.banRsn}" /></td>
						<td>
							<button id="btnDeleteBanMber" name="btnDeleteBanMber" class="btn_S btn_yellow" type="button" data-nm="<c:out value="${banMberList.banNm}"/>" data-id="<c:out value="${banMberList.banId}"/>">차단 해제</button>
						</td>
					</tr>
					<c:set var="currIdx" value="${currIdx-1 }" />
				</c:forEach>
			</tbody>
		</table>
	</form>
	<!-- 페이징 -->
	<c:out value="${banMberListPaging.pageTag }" escapeXml="false" />
	<!-- //페이징 -->

</div>



<!-- //셀렉트table -->
<script type="text/javascript">


	// 검색 (엔터)
	$(document).on('keydown', '#inpSrchwrd', function(key) {
		if (key.keyCode == 13) {
			event.preventDefault();
			searchMberList();
		}
	});

	// 검색
	$(document).on('click', '#btnSrch', function() {

		//목록수 설정
		var index_val = $("#srchPaging option:selected").val();
		$("#pageIndex").val(index_val);
		searchMberList();

	});

	// 검색 function
	function searchMberList() {
		$('#mberListForm').attr('action', '/apple/mm/mber/selectBanMberList.do').submit();
	}

	//차단 해제
	$(document).on('click', '#btnDeleteBanMber', function() {
		if(!confirm("해당 회원의 차단을 해제하시겠습니까?")) return;
	
		$.ajax({
			type : "post",
			url : "/apple/mm/mber/deleteBanMber.do",
			data : { 
				banId : $(this).attr("data-id"),
				banNm : $(this).attr("data-nm"),
				sysId : '<c:out value="${mbMap.sysId }"/>'
			},
			dataType : "json",
			success : function(data) {
				if (data.resultAt == 'Y') {
					alert("차단 목록에서 제거되었습니다.");
					$("#mberListForm").attr('action','/apple/mm/mber/selectBanMberList.do').submit();
				} else {
					alert("차단 목록 제거 중 오류가 발생되었습니다.");
				}
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}	
		});
	});
	//회원 목록 이동
	$(document).on('click', '#btnMberList', function() {
		$('#mberListForm').attr('action', '/apple/mm/mber/selectMberList.do').submit();
	});
</script>