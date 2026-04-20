<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- <link href="/css/sch/co/na/ntt.css" rel="stylesheet"> -->
<h2 id="pageTitle">민원신청 목록</h2>
<div>
	<div class="cntBdoy">
		<!-- 게시판 상단 -->
		<div class="board_box">
		<section class="boardTop">
			<form id="listForm" name="listForm" method="post">
				<input type="hidden" id="cvplSeq" name="cvplSeq" value="">
				<input type="hidden" id="sdate" name="sdate" value="">
				<input type="hidden" id="edate" name="edate" value="">
				
				<p class="board-total">
					<span>전체<strong class="pc_blue"><c:out value="${pagingList.totalCoComma}"/></strong>건</span>
					<span><strong class="pc_blue"><c:out value="${pagingList.currPage}"/>/<c:out value="${pagingList.totalPage}"/></strong>페이지</span>
				</p>
				<fieldset class="board-srch">
					<div>
						<select id="srchYear" name="srchYear" title="민원목록을 조회할 년도를 선택해주세요." class="selTxt">
							<option value="">년도</option>
							
							<c:forEach var="year" items="${yearList}" varStatus="status">
							<c:set var="selected" value="" />
								<c:if test="${year.year eq srchYear}">
									<c:set var="selected" value="selected" />
								</c:if>
							<option value="<c:out value="${year.year}" />" <c:out value="${selected}" />><c:out value="${year.year}" />년도</option>
							</c:forEach>
	 					</select>
	 					<select id="srchMonth" name="srchMonth" title="민원목록을 조회할 월을 선택해주세요." class="selTxt" <c:if test="${srchYear eq '' && srchMonth eq ''}">disabled</c:if>>
							<option value="">월</option>
							<option value="01" <c:if test="${srchMonth eq '01'}">selected</c:if>>01월</option>
							<option value="02" <c:if test="${srchMonth eq '02'}">selected</c:if>>02월</option>
							<option value="03" <c:if test="${srchMonth eq '03'}">selected</c:if>>03월</option>
							<option value="04" <c:if test="${srchMonth eq '04'}">selected</c:if>>04월</option>
							<option value="05" <c:if test="${srchMonth eq '05'}">selected</c:if>>05월</option>
							<option value="06" <c:if test="${srchMonth eq '06'}">selected</c:if>>06월</option>
							<option value="07" <c:if test="${srchMonth eq '07'}">selected</c:if>>07월</option>
							<option value="08" <c:if test="${srchMonth eq '08'}">selected</c:if>>08월</option>
							<option value="09" <c:if test="${srchMonth eq '09'}">selected</c:if>>09월</option>
							<option value="10" <c:if test="${srchMonth eq '10'}">selected</c:if>>10월</option>
							<option value="11" <c:if test="${srchMonth eq '11'}">selected</c:if>>11월</option>
							<option value="12" <c:if test="${srchMonth eq '12'}">selected</c:if>>12월</option>
	 					</select>
	 					<select id="srchSttusCode" name="srchSttusCode" title="민원목록을 조회할 상태를 선택해주세요." class="selTxt">
							<option value="">상태</option>
							<option value="0" <c:if test="${srchSttusCode eq '0'}">selected</c:if>>상태없음</option>
							<option value="1" <c:if test="${srchSttusCode eq '1'}">selected</c:if>>접수</option>
							<option value="2" <c:if test="${srchSttusCode eq '2'}">selected</c:if>>완료</option>
							<option value="3" <c:if test="${srchSttusCode eq '3'}">selected</c:if>>미접수</option>
							<option value="4" <c:if test="${srchSttusCode eq '4'}">selected</c:if>>미처리</option>
	 					</select>
	 					<select id="srchSeCode" name="srchSeCode" title="민원목록을 조회할 유형를 선택해주세요." class="selTxt">
							<option value="">유형</option>
							<option value="1" <c:if test="${srchSeCode eq '1'}">selected</c:if>>비밀번호</option>
							<option value="2" <c:if test="${srchSeCode eq '2'}">selected</c:if>>이름</option>
							<option value="3" <c:if test="${srchSeCode eq '3'}">selected</c:if>>생년월일</option>
							<option value="4" <c:if test="${srchSeCode eq '4'}">selected</c:if>>본인인증</option>
							<option value="5" <c:if test="${srchSeCode eq '5'}">selected</c:if>>기관계정</option>
							<option value="6" <c:if test="${srchSeCode eq '6'}">selected</c:if>>개선요청</option>
	 					</select>
	 					<input name="srchText" id="srchText" title="이름을 입력하세요." class="txt" value="<c:out value="${srchText}"/>" placeholder="이름 입력" type="text">
						<button type="submit" title="검색" class="btnSearch">검색</button>
					</div>
				</fieldset>
			</form>
		</section>
		</div>
		<div id="noticeNote">
			<span class="nTit">알림 상태 설명</span><img class="nImgPhone" src="/images/sch/web/minwon/sub/icon_mobile.png">
			<span class="nInfo">휴대전화</span><img src="/images/sch/web/minwon/sub/icon_letter.png">
			<span class="nInfo">이메일</span><span class="nInfo">(없음) 개인정보삭제/받지않음</span>
		</div>
		<!-- //게시판 상단 -->
		
		<!-- 게시판 : 리스트 -->
		<div class="board-text">
			<table>
				<caption>민원신청 목록</caption>
				<colgroup>
					<col style="width:10%" class="bdNum">
					<col style="width:10%" class="bdSta">
					<col style="width:15%" class="bdType">
					<col style="width:*" class="bdName">
					<col style="width:12%" class="bdAppdate">
					<col style="width:12%" class="bdDuedate">
					<col style="width:10%" class="bdDevice">
					<col style="width:7%" class="bdCount">
				</colgroup>
				<thead>
					<tr>
						<th class="bdNum">번호</th>
						<th class="bdSta">상태</th>
						<th class="bdType">유형</th>
						<th class="bdName">이름</th>
						<th class="bdAppdate">신청일</th>
						<th class="bdDuedate">완료일</th>
						<th class="bdDevice">알림</th>
						<th class="bdCount">조회</th>
					</tr>
				</thead>
				<tbody>
				<c:set var="currIdx" value="${pagingList.maxIdx}" />
				<c:forEach items="${pagingList.list}" var="cvpl" varStatus="status">
					<tr class="ac" style="cursor:pointer" data-id="<c:out value="${cvpl.cvplSeq}" />">
						<td scope="col" class="ac"><c:out value="${currIdx}"/></td>
						<td scope="col" class="ac"><c:out value="${cvpl.cvplSttusNm}"/></td>
						<td scope="col" class="ac"><c:out value="${cvpl.cvplSeNm}"/></td>
						<td scope="col" class="ac"><c:out value="${cvpl.legacyUserNm}"/></td>
						<td scope="col" class="ac"><c:out value="${cvpl.regDt}"/></td>
						<td scope="col" class="ac"><c:out value="${cvpl.trede}"/></td>
						<td scope="col" class="ac">
							<c:choose>
								<c:when test="${cvpl.ntcnSeCode eq '1'}">
									<img class="nImgPhone" src="/images/sch/web/minwon/sub/icon_mobile.png">
								</c:when>
								<c:when test="${cvpl.ntcnSeCode eq '2'}">
									<img class="nImgPhone" src="/images/sch/web/minwon/sub/icon_letter.png">
								</c:when>
							</c:choose>
						</td>
						<td scope="col" class="ac"><c:out value="${cvpl.rdcnt}"/></td>
						<c:set var="currIdx" value="${currIdx - 1}" />
					</tr>
				</c:forEach>
				</tbody>
			</table>
		</div>
		<!-- //게시판 : 리스트 -->
		<c:out value="${pagingList.pageTag}" escapeXml="false"/>
		<div class="btnGrp pdb20">
		<a href="#btn" id="removeAll"><span>개인정보삭제</span></a>
		</div>
	</div>
</div>


<script type="text/javascript">
$().ready(function() {
	$(".board-text tbody tr").click(function() {
		var dataId = $(this).attr("data-id");
		$("#cvplSeq").val(dataId);

		$("#listForm").attr("action", "info.do");
		$("#listForm").submit();
	});
});

$("#srchYear").change(function() {
	var state = jQuery("#srchYear option:selected").val();
	if ( state >0 ) {
		$("#srchMonth").attr("disabled", false);
	} else {
		$("#srchMonth").attr('disabled', true);
	}
});

// 개인정보삭제
$("#removeAll").click(function() {

	
	var todayDate = new Date();
	todayDate.setMonth(todayDate.getMonth()-4);
	var y1 = todayDate.getFullYear();
	var m1 = todayDate.getMonth()+1;
	if(m1<10) {
		m1 = "0"+m1
	}
	var d1 = todayDate.getDate();
	if(d1<10) {
		d1 = "0"+d1
	}
	todayDate.setMonth(todayDate.getMonth()+3);
	var y2 = todayDate.getFullYear();
	var m2 = todayDate.getMonth()+1;
	if(m2<10) {
		m2 = "0"+m2
	}
	var d2 = todayDate.getDate();
	if(d2<10) {
		d2 = "0"+d2
	}
	var isConfirm = confirm("신청된 민원의 개인정보를 일괄 삭제 하시겠습니까?\n삭제 기간 : "+ y1 + "-" + m1 + "-" + d1 + " ~ "+ y2 + "-" + m2 + "-" + d2);
	if (!isConfirm) {
		return;
	} else {
		$("#sdate").val(y1+"/"+m1+"/"+d1);
		$("#edate").val(y2+"/"+m2+"/"+d2);
	}
	
	$.ajax({
		type	: "post",
		url		: "removeAll.do",
		data	: $("[name='listForm']").serialize(),
		dataType: "json",
		success : function(response, status, xhr) {
			var result	= response.result;
			var message = response.message;
			
			if (result == 'fail' || !!message) {
				alert(result);
				alert(message);
			} else {
				alert("삭제하였습니다");
				$("#srchForm").attr("action", "list.do").submit();
			}
		}
	});  
});

</script>