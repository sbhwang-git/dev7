<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<% request.setCharacterEncoding("UTF-8"); %>

<script type="text/javascript">
//검색 (클릭)
function goSearch() {
	$("#myRsvListForm").attr("action", "/<c:out value='${ctx}'/>/mp/selectMyRsvList.do").submit();
}

//검색 (엔터)
$(document).on('keydown', '#srchTxt', function(key) {
	
	if (key.keyCode == 13) {
		$("#myRsvListForm").attr("action", "/<c:out value='${ctx}'/>/mp/selectMyRsvList.do").submit();
	}
	
});

//예약 api 링크 이동
function goUrlLink(sn) {
	const retUrl = encodeURIComponent("https://service.cne.go.kr/yeyak/myPage/myRsvPblprfrInfo.do?rsvNum="+sn+"");
 	const url = "https://service.cne.go.kr/yeyak/apiChkLogin.do?retUrl=" + retUrl;
 	window.open(url, "_blank");
}
</script>

<form id="myRsvListForm" name="myRsvListForm" method="post">
	<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>">
	<input type="hidden" id="mi" name="mi" value="<c:out value="${mi }"/>">
	<input type="hidden" id="rsvTy" name="rsvTy" value="<c:out value="${commonMap.rsvTy }"/>">
	
	<c:import url="/WEB-INF/jsp/nfu/sch/ad/mp/tab.jsp">
		<c:param name="tabTy" value="6" />
		<c:param name="rsvTy" value="3" />
	</c:import>
	
	
	<!-- 검색영역 -->
    <div class="portal_brd_srch">
	    <fieldset>
	    	<legend class="hid">게시판 검색영역</legend>
	    	<select class="w1" name="pageIndex" id="pageIndex" title="게시물 보기 개수 선택">
	        	<option value=10 title="10건" <c:if test="${commonMap.pageIndex eq '10'}">selected</c:if> >10개씩 보기</option>
				<option value=20 title="20건" <c:if test="${commonMap.pageIndex eq '20'}">selected</c:if> >20개씩 보기</option>
				<option value=30 title="30건" <c:if test="${commonMap.pageIndex eq '30'}">selected</c:if> >30개씩 보기</option>
				<option value=40 title="40건" <c:if test="${commonMap.pageIndex eq '40'}">selected</c:if> >40개씩 보기</option>
				<option value=50 title="50건" <c:if test="${commonMap.pageIndex eq '50'}">selected</c:if> >50개씩 보기</option>
	      	</select>
			<input class="w3" type="text" id="srchTxt" name="srchTxt" value="${commonMap.srchTxt }" title="예약번호 입력" placeholder="예약번호를 입력하세요">
			<button type="submit" onclick="javascript:goSearch();" title="검색">검색<i class="ri-search-line" aria-hidden="true"></i></button>
	    </fieldset>
	</div>
	<!-- //검색영역 -->

	<div class="portal_info_txt">
    	해당 예약을 클릭하시면 통합예약 홈페이지(새 창)로 이동합니다. 예약 취소는 통합예약 홈페이지에서만 가능합니다.
	</div>

	<!-- brd_top -->
	<div class="portal_brd_top">
		<ul class="brd_total">
			<li>전체게시글 <span><strong><c:out value="${empty myRsvListPaging.totalCoComma ? 0 : myRsvListPaging.totalCoComma}" /></strong>건</span></li>
          	<li>현재 페이지 <span><strong><c:out value="${empty myRsvListPaging.currPage ? 0 : myRsvListPaging.currPage}" /></strong>/<c:out value="${empty myRsvListPaging.totalPage ? 0 : myRsvListPaging.totalPage}" /></span></li>
		</ul>
	</div>
	<!-- //brd_top -->

	<!-- tbl_st -->
	<div class="tbl_list tbl_st"> <!-- 리스트 화면일 경우 tbl_list 클래스 추가 -->
		<table>
        	<colgroup>
	            <col style="width: 5%;">
	            <col style="width: 12%;">
	            <col style="width: 18%;">
	            <col>
	            <col style="width: 5%;">
	            <col style="width: 7%;">
	            <col style="width: 10%;">
	            <col style="width: 10%;">
				<col style="width: 7%;">
			</colgroup>
			<thead>
				<tr>
					<th>순번</th>
					<th>예약번호</th>
					<th>기관명</th>
					<th>공연명</th>
					<th>차순</th>
					<th>인원</th>
					<th>신청일자</th>
					<th>공연일자</th>
					<th>예약상태</th>
				</tr>
			</thead>
			<tbody>
				<c:set var="currIdx" value="${myRsvListPaging.maxIdx }" />
				<c:if test="${not empty myRsvListPaging.list}">
					<c:forEach var="rsv" items="${myRsvListPaging.list }" varStatus="status">
		        	<tr>
						<td class="modNone"><c:out value="${currIdx}" /></td>
						<td>
							<em class="mTit">예약번호</em>
							<a href="javascript:void(0)" onclick="goUrlLink('${rsv.rsvNum}')" title="새창 열기" class="reser_num"><c:out value="${rsv.rsvNum}" /></a>
		              	</td>
		              	<td>
		                	<em class="mTit">기관명</em>
		                	<c:out value="${rsv.insttNm}" />
		              	</td>
		              	<td class="bbs_tit">
		                	<em class="mTit">공연명</em>
		                	<c:out value="${rsv.pblprfrSeCdNm}" /><br/>
		                	<c:out value="${rsv.pblprfrNm}" />
		              	</td>
		              	<td>
		                	<em class="mTit">차순</em>
		                	<c:out value="${rsv.pblprfrOdr}" />
		              	</td>
		              	<td>
		                	<em class="mTit">인원</em>
		                	<c:out value="${rsv.rsvNmpr}" />명
		              	</td>
		              	<td>
		                	<em class="mTit">신청일자</em>
		                	<c:out value="${fn:substring(rsv.rsvReqstDt, 0,10)}" />
		              	</td>
		              	<td>
		                	<em class="mTit">공연일자</em>
		                	<c:out value="${rsv.rsvDtTc}" />
		              	</td>
		              	<td>
		                	<em class="mTit">예약상태</em>
		                	<c:out value="${rsv.pblprfrRsvSttusCdNm}" />
		              	</td>
					</tr>
					<c:set var="currIdx" value="${currIdx-1 }" />
					</c:forEach>
				</c:if>
				<c:if test="${empty myRsvListPaging.list}">
					<tr>
						<td colspan="9">등록한 예약 내역이 없습니다.</td>
					</tr>
				</c:if>
			</tbody>
		</table>
	</div>
	<!-- //tbl_st -->

</form>

<!-- 페이징 -->
<c:out value="${myRsvListPaging.pageTag }" escapeXml="false" />
