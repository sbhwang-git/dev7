<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style type="text/css">
.select_tb td, th { text-align: center !important; }
.backBtn { text-align: center !important; }
.mber{ width:48%; float:right; height:100%; }
.give{ width:48%; height:100%; float:left; }
.authorList{ width:100%; padding-bottom: 100%; } 
.ajaxTb{ height:350px;overflow:auto; }
.srchBtn{ padding-top: 2px; }

/* 콘텐츠 레이어 */
.insttPstyle {
	opacity:0;
	display:none;
	position:relative;
	border:5px solid #fff;
	padding:20px;
	background-color:#fff;
	width: 80%; 
	height: 80%; 
	overflow-y: scroll
}
</style>

<script type="text/javascript">
$(document).ready(function(){
	$('.authorList').hide();
});
</script>

<div class = "mber_box">

	<c:if test="${mbMap.adminAt eq 'Y' }">
		<c:import url="/apple/mm/mber/selectMberTab.do"/>
	</c:if>

<h4 class="tit1">전체 회원 목록</h4>
 <div class="top_box">
	<form id="mberListForm" name="mberListForm" method="post" target="_self">
		<input type="hidden" name="sysSize" value="<c:out value="${mbMap.sysSize }"/>"/>
		<input type="hidden" name="srchTy" id="srchTy" value="<c:out value="${mbMap.srchTy }"/>"">
		<input type="hidden" name="mberId" id="mberId" />
		
		<section class="boardTop">
			<p class="board-total">
			<span>전체<strong><c:out value="${mberListPaging.totalCo }"/></strong>명</span>
				&nbsp;&nbsp;
				<select name="pageIndex" id="srchPaging" class="" title="페이지 목록 수를 선택해주세요.">
					<option value="10" title="10건" <c:if test="${mbMap.pageIndex eq '10'}">selected</c:if>>10건</option>
					<option value="20" title="20건" <c:if test="${mbMap.pageIndex eq '20'}">selected</c:if>>20건</option>
					<option value="30" title="30건" <c:if test="${mbMap.pageIndex eq '30'}">selected</c:if>>30건</option>
					<option value="40" title="40건" <c:if test="${mbMap.pageIndex eq '40'}">selected</c:if>>40건</option>
					<option value="50" title="50건" <c:if test="${mbMap.pageIndex eq '50'}">selected</c:if>>50건</option>
				</select>
				&nbsp;
				<span><strong><c:out value="${mberListPaging.currPage}"/>/<c:out value="${mberListPaging.totalPage}"/></strong>페이지</span>
		  		&nbsp;
				<input name="srchMber" id="srchMber" title="검색단어" class="input_200" type="text" value="<c:out value="${mbMap.srchMber }"/>" placeholder="기관명, 이름, 아이디 입력">
				<button type="button" id="btnSrch" title="검색" class="btnSearch">검색</button>
			</p>
		</section>
	</form>
</div>

<div class="post_view">
		
	<!-- 셀렉트table -->
	<table class="select_tb mberList">
		<colgroup>
			<col style="width: 10%;" >
			<col style="width: 15%;" >
			<col style="width: 15%;" >
			<col style="width: 15%;" >
			<col style="width: 10%;" >
			<col style="width: 10%;" >
			<col style="width: 15%;" >
			<col style="width: 10%;" >
		</colgroup>
		<thead>
			<tr>
				<th>번호</th>
				<th>아이디</th>
				<th>이름</th>
				<th>휴대폰</th>
				<th colspan='2'>소속기관</th>
				<th>가입일</th>
				<th></th>
			</tr>
		</thead>
		<tbody id="mberListBody">
		 <c:set var="currIdx" value="${mberListPaging.maxIdx }" />
			<c:forEach varStatus="status" var="mberList" items="${mberListPaging.list}">
				<tr>
					<td><c:out value="${status.count}"/></td>
					<td><strong><c:out value="${mberList.mberId}"/></strong></td>
					<td><c:out value="${mberList.mberNm}"/></td>
					<td><c:out value="${mberList.mbtlnum}"/></td>
					<td>
						<strong><c:out value="${mberList.insttCnt}"/></strong>&nbsp;개&nbsp;&nbsp;
					</td>
					<td>
						<a href="#info" id="srchInsttBtn" title="소속조회" class="btn_M btn_yellow" data-cnt="<c:out value="${mberList.insttCnt}"/>"
							 data-id="<c:out value="${mberList.mberId}" />" data-nm="<c:out value="${mberList.mberNm}" />" >소속조회</a> 
					</td>
					<td><c:out value="${mberList.creatDt}"/></td>
					<td>
						<a href="#info" id="paramMberId" title="아이디" data-id="<c:out value="${mberList.mberId}" />" class="btn_M btn_green">회원조회</a>
					</td>
				</tr>
				<c:set var="currIdx" value="${currIdx-1 }" />
			</c:forEach>
		</tbody>
	</table>
	
	<!-- 페이징 -->
	<c:out value="${mberListPaging.pageTag }" escapeXml="false"/>
	<!-- //페이징 -->
	
	</div>
  </div>
  
  <!--회원 소속 기관 리스트 -->
  <div id="selectInfoDiv" class="insttPstyle" style="">
	<div id="selectInfoDivCnt"></div>
  </div>
  
<!-- //셀렉트table -->
<script type="text/javascript">

		//홈페이지 목록 이동
		$(document).on( 'click', '#btnSysList', function() {
			location.href = "/apple/mm/mber/selectMberSysList.do";
		});
		
		// 검색 (엔터)
		$(document).on('keydown', '#srchMber', function(key) {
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
			$('#mberListForm').attr('action', '/apple/mm/mber/selectAllMberList.do').submit();
		}
		
		//소속기관 조회 
		$(document).on('click', '#srchInsttBtn', function() {
			
			var insttCnt = $(this).attr("data-cnt");
			if ( insttCnt == 0 ) {
				 alert("소속 기관이 없는 회원입니다.");
				 return;
				
			} else {
				
				$.ajax({
					type : "post",
					url : "/apple/mm/mber/selectMberInstt.do",
					data : { 
						srchMberId : $(this).attr("data-id"),
							mberNm : $(this).attr("data-nm")
					},
					success : function(data) {

						$('#selectInfoDivCnt').html(data);
						
						$('#selectInfoDiv').bPopup({
							modalClose : false,
							opacity : 0.6,
							position:[230, 60]
						});
						
					},
					error : function(data) {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}		
				});	
				
			}
				
		});
		
		
		// 사용자 정보 조회
		$(document).on( 'click', '#paramMberId', function() {
			$("#mberId").val($(this).attr("data-id"));
			$("#mberListForm").attr("action", "/apple/mm/mber/selectMberBaseInfo.do").submit();
							
		});
		
</script>