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
	const retUrl = encodeURIComponent("https://service.cne.go.kr/yeyak/myPage/myRsvRumInfo.do?rsvNum="+sn+"");
 	const url = "https://service.cne.go.kr/yeyak/apiChkLogin.do?retUrl=" + retUrl;
 	window.open(url, "_blank");
}
</script>

<form id="myRsvListForm" name="myRsvListForm" method="post">
	<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>">
	<input type="hidden" id="mi" name="mi" value="<c:out value="${mi }"/>">
	<input type="hidden" id="rsvTy" name="rsvTy" value="<c:out value="${commonMap.rsvTy }"/>">
	<input type="hidden" id="rsvNum" name="rsvNum" value="">
	
	<c:import url="/WEB-INF/jsp/nfu/sch/ad/mp/tab.jsp">
		<c:param name="tabTy" value="6" />
		<c:param name="rsvTy" value="6" />
	</c:import>
	
	<!-- 검색영역 -->
    <!-- <div class="portal_brd_srch">
	    <fieldset>
	    	<legend class="hid">게시판 검색영역</legend>
	    	<select class="w1" name="" id="" title="게시물 보기 개수 선택">
	        	<option value="">10개씩 보기</option>
	        	<option value="">20개씩 보기</option>
	      	</select>
			<select class="w2" name="" id="" title="검색조건 선택">
	        	<option value="">전체</option>
	        	<option value="">기관명</option>
			</select>
			<input class="w3" type="text" id="brd_srch" name="brd_srch" value="" title="검색어 입력" placeholder="검색어를 입력하세요">
			<button type="submit" title="검색">검색<i class="ri-search-line" aria-hidden="true"></i></button>
	    </fieldset>
	</div> -->
	<!-- //검색영역 -->

	<div class="portal_info_txt">
    	해당 예약을 클릭하시면 통합예약 홈페이지(새 창)로 이동합니다. 예약 취소는 통합예약 홈페이지에서만 가능합니다.
	</div>

	<!-- 선착순 객실 목록 영역 -->
	<h3 class="tit1" style="margin-top:2rem; font-weight: 700;">선착순 객실 목록</h3>
	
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
	            <col style="width: 12%;" >
				<%-- <col style="width: 13%;" > --%>
				<col style="width: 9%;" >
				<col style="width: 15%;" >
				<col style="width: 13%;" >
				<col style="width: 18%;" >
			</colgroup>
			<thead>
				<tr>
					<th>투숙일자</th>
					<!-- <th>결제 및 취소</th> -->
					<th>정원</th>
					<th>예약요금</th>
					<th>예약상태</th>
					<th>인증</th>
				</tr>
			</thead>
			<tbody>
				<c:set var="currIdx" value="${myRsvListPaging.maxIdx }" />
				<c:if test="${not empty myRsvListPaging.list}">
					<c:forEach var="rsv" items="${myRsvListPaging.list }" varStatus="status" >
		        	<tr>
		              	<td>
		                	<em class="mTit">투숙일자</em>
		                	<a href="javascript:void(0)" onclick="goUrlLink('${rsv.rsvNum}')" title="새창 열기" class="reser_num">
		                		<c:out value="${fn:split(rsv.rsvBeginDt, ' ')[0]}" />
		                	</a>
		              	</td>
		              	<%-- <td>
		              		<em class="mTit">결제 및 취소</em>
		              		<c:if test="${rsv.rumRsvSttusCdNm eq '입금대기' || rsv.rumRsvSttusCdNm eq '예약완료'}">
								<a class="bp-btn rsvNum" href="javascript:goViewRsvRum('<c:out value='${rsv.rsvNum}'/>', 'view', this)">
								<span>
									<c:if test="${rsv.endYn ne 'END' }">결제 및 취소</c:if>
									<c:if test="${rsv.endYn eq 'END' }">상세보기</c:if>
								</span> 
								</a>
							</c:if>
		              	</td> --%>
		              	<td>
		                	<em class="mTit">정원</em>
		                	<c:out value="${rsv.stdrNmpr}" />명
		              	</td>
		              	<td>
		                	<em class="mTit">예약요금</em>
		                	<fmt:formatNumber value="${rsv.totalRsvChrge}" pattern="#,###"/>원
		              	</td>
		              	<td>
		                	<em class="mTit">예약상태</em>
		                	<c:out value="${rsv.rumRsvSttusCdNm}" />
		              	</td>
		              	<td>
		              		<em class="mTit">인증</em>
							<c:choose>
								<c:when test="${rsv.rumRsvctmSe eq 'sklstf'}">
									<c:if test="${rsv.rumRsvSttusCd ne 'rsvctmCancl' && rsv.rumRsvSttusCd ne 'waitCancl' && rsv.rumRsvSttusCd ne 'payCancl'}">
										<c:if test="${rsv.endYn ne 'END'}">
											<c:if test="${rsv.epkiCertAt ne 'Y'}">
												<span><strong>교육디지털원패스</strong><em>인증필요</em></span>
											</c:if>
										</c:if>
										<c:if test="${rsv.epkiCertAt eq 'Y'}">
											교육디지털원패스 인증완료
										</c:if>
									</c:if>
								</c:when>
								<c:when test="${rsv.rumRsvctmSe eq 'retirePbsvnt'}">
									<c:choose>
										<c:when test="${rsv.retirePbsvntCnfrm > 0}">
											퇴직공무원(20년 이상)
										</c:when>
										<c:otherwise>
											퇴직증명서 필요
										</c:otherwise>
									</c:choose>
								</c:when>
								<c:otherwise>
									재직증명서 필요
								</c:otherwise>
							</c:choose>
						</td>
					</tr>
					<c:set var="currIdx" value="${currIdx-1 }" />
					</c:forEach>
				</c:if>
				<c:if test="${empty myRsvListPaging.list}">
					<tr>
						<td colspan="5">등록한 예약 내역이 없습니다.</td>
					</tr>
				</c:if>
			</tbody>
		</table>
	</div>
	<!-- //tbl_st -->
</form>

<!-- 페이징 -->
<c:out value="${myRsvListPaging.pageTag }" escapeXml="false" />

<!-- 추첨제 객실 목록 영역 -->
<h3 class="tit1" style="margin-top:2rem; margin-bottom:2rem; font-weight: 700;">추첨제 객실 목록</h3>

<!-- tbl_st -->
<div class="tbl_list tbl_st"> <!-- 리스트 화면일 경우 tbl_list 클래스 추가 -->
	<table>
       	<colgroup>
            <col style="width: 10%;" >
			<%-- <col style="width: 12%;" > --%>
			<col style="width: 5%;" >
			<col style="width: 10%;" >
			<col style="width: 10%;" >
			<col style="width: 5%;" >
			<col style="width: 5%;" >
			<col style="width: 14%;" >
			<col style="width: 15%;" >
		</colgroup>
		<thead>
			<tr>
				<th>투숙일자</th>
				<!-- <th>결제 및 취소</th> -->
				<th>정원</th>
				<th>예약요금</th>
				<th>신청방법</th>
				<th>확정여부</th>
				<th>당첨여부</th>
				<th>예약상태</th>
				<th>인증</th>
			</tr>
		</thead>
		<tbody>
			<c:if test="${not empty myRsvListPaging.drwtList}">
				<c:forEach var="drwt" items="${myRsvListPaging.drwtList}" varStatus="status" >
	        	<tr>
	              	<td>
	                	<em class="mTit">투숙일자</em>
	                	<a href="javascript:void(0)" onclick="goViewRsv(${drwt.rsvNum})" title="새창 열기" class="reser_num">
	                		<c:out value="${fn:split(drwt.rsvBeginDt, ' ')[0]}" />
	                	</a>
	              	</td>
	              	<%-- <td>
	              		<em class="mTit">결제 및 취소</em>
	              		<c:if test="${drwt.rumRsvSttusCdNm eq '입금대기' || drwt.rumRsvSttusCdNm eq '예약완료'}">
							<a class="bp-btn rsvNum" href="javascript:goViewRsvRum('<c:out value='${rsv.rsvNum}'/>', 'view', this)">
							<span>
								<c:if test="${drwt.endYn ne 'END' }">결제 및 취소</c:if>
								<c:if test="${drwt.endYn eq 'END' }">상세보기</c:if>
							</span> 
							</a>
						</c:if>
	              	</td> --%>
	              	<td>
	                	<em class="mTit">정원</em>
	                	<c:out value="${drwt.stdrNmpr}" />명
	              	</td>
	              	<td>
	                	<em class="mTit">예약요금</em>
	                	<fmt:formatNumber value="${drwt.totalRsvChrge}" pattern="#,###"/>원
	              	</td>
	              	<td>
	              		<em class="mTit">신청방법</em>
						<c:if test="${drwt.spareRoomAt eq 'Y'}">남은방</c:if>
						<c:if test="${drwt.spareRoomAt ne 'Y'}">추첨제</c:if>
					</td>
					<td>
						<em class="mTit">확정여부</em>
						<c:if test="${drwt.dcsnAt eq 'Y'}">확정</c:if>
						<c:if test="${drwt.dcsnAt ne 'Y'}">미확정</c:if>
					</td>
					<td>
						<em class="mTit">당첨여부</em>
						<c:if test="${drwt.dcsnAt eq 'Y'}">
							<c:out value="${drwt.drwtSttusNm}"/>
						</c:if>
					</td>
	              	<td>
	                	<em class="mTit">예약상태</em>
	                	<c:if test="${drwt.dcsnAt eq 'Y'}"><c:out value="${drwt.rumRsvSttusCdNm}" /></c:if>
						<c:if test="${drwt.drwtSttus eq 'CANCL'}"><c:out value="${drwt.drwtSttusNm }" /></c:if>
						<c:if test="${drwt.dcsnAt ne 'Y'}"></c:if>
	              	</td>
	              	<td>
	              		<em class="mTit">인증</em>
						<c:if test="${drwt.dcsnAt eq 'Y' and drwt.drwtSttus eq 'PRZWIN'}">
							<c:choose>
								<c:when test="${drwt.rumRsvctmSe eq 'sklstf'}">
									<c:if test="${drwt.rumRsvSttusCd ne 'rsvctmCancl' && drwt.rumRsvSttusCd ne 'waitCancl' && drwt.rumRsvSttusCd ne 'payCancl'}">
										<c:if test="${drwt.endYn ne 'END'}">
										<c:if test="${drwt.epkiCertAt ne 'Y'}">
											<span><strong>교육디지털원패스</strong><em>인증필요</em></span>
										</c:if>
										</c:if>
										<c:if test="${drwt.epkiCertAt eq 'Y'}">
											교육디지털원패스 인증완료
										</c:if>
									</c:if>a
								</c:when>
								<c:when test="${drwt.rumRsvctmSe eq 'retirePbsvnt'}">
									<c:choose>
										<c:when test="${drwt.retirePbsvntCnfrm > 0}">
											퇴직공무원(20년 이상)
										</c:when>
										<c:otherwise>
											퇴직증명서 필요
										</c:otherwise>
									</c:choose>
								</c:when>
								<c:otherwise>
									재직증명서 필요
								</c:otherwise>
							</c:choose>
						</c:if>
					</td>
				</tr>
				</c:forEach>
			</c:if>
			<c:if test="${empty myRsvListPaging.drwtList}">
				<tr>
					<td colspan="8">등록한 예약 내역이 없습니다.</td>
				</tr>
			</c:if>
		</tbody>
	</table>
</div>
<!-- //tbl_st -->
