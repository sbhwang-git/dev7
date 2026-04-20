<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<style>

</style>
<script type="text/javascript">
$(document).ready( function() {
	
	$('#pageTitle').text("마이페이지");
	$('#sideContent h1').text("마이페이지");
	$('.sideNavi').remove();
});
</script>
<style>
	/* bookmrkList optgroup에만 스타일 적용 */
	#bookmrkList {
		font-weight: bold; /* 텍스트를 굵게 */
		background-color: #ffff00; /* 배경색 */
	}
	/* bookmrkList optgroup 안의 option 스타일 */
	#bookmrkList option {
		background-color: #ffff00;
	}
</style>

<!-- 게시판 상단 -->
<div class="board_box">
	<section class="boardTop">
		<form name="srchForm" id="srchForm" method="post">
			<p class="board-total">
				<span>전체 <strong class="pc_blue">${nttListPaging.totalCoComma } </strong>건</span>
				<span><strong class="pc_blue">${nttListPaging.currPage }</strong>/${nttListPaging.totalPage }페이지</span>
			</p>
			<!-- 게시판 검색 -->
			<fieldset class="board-srch">
				<div>
					<select name="srchSysId" id="srchSysId" class="srchSysId" title="홈페이지를 선택해주세요">
						<optgroup label="즐겨찾는 홈페이지" id="bookmrkList">
							<c:forEach var="sysList" items="${usrSysList}">
								<c:if test="${sysList.bookmrkYn eq 'Y'}">
									<option value="<c:out value="${sysList.sysId}"/>" title="<c:out value="${sysList.sysNm}" />" <c:if test="${sysList.sysId eq srchSysId}">selected</c:if> /><c:out value="${sysList.sysNm}" /></option>
								</c:if>
							</c:forEach>
						</optgroup>
						<c:forEach var="sysList" items="${usrSysList}">
							<c:if test="${empty sysList.bookmrkYn || sysList.bookmrkYn eq 'N'}">
								<option value="<c:out value="${sysList.sysId}"/>" title="<c:out value="${sysList.sysNm}" />" <c:if test="${sysList.sysId eq srchSysId}">selected</c:if> /><c:out value="${sysList.sysNm}" /></option>
							</c:if>
						</c:forEach>
					</select>
					<select name="listCo" class="BD_tm_none selTxt" title="한페이지당 게시물 갯수">
						<option value="10" <c:if test="${ listCo == 10  }">selected</c:if> >10건</option>
						<option value="20" <c:if test="${ listCo == 20  }">selected</c:if> >20건</option>
						<option value="30" <c:if test="${ listCo == 30  }">selected</c:if> >30건</option>
						<option value="40" <c:if test="${ listCo == 40  }">selected</c:if> >40건</option>
						<option value="50" <c:if test="${ listCo == 50  }">selected</c:if> >50건</option>
					</select>
					<c:set var="searchTitleAll" value="제목+내용"/>
					<c:set var="searchTitleSj" value="제목"/>
					<c:set var="searchTitleCn" value="내용"/>
					<select name="searchType" title="검색옵션" class="selTxt">
						<option value="all" <c:if test="${srchMap.searchType == 'all'}">selected</c:if>>${searchTitleAll}</option>
						<option value="sj"  <c:if test="${srchMap.searchType == 'sj'}">selected</c:if>>${searchTitleSj}</option>
						<option value="cn" <c:if test="${srchMap.searchType == 'cn'}">selected</c:if>>${searchTitleCn}</option>
					</select>
					<input name="searchValue" id="searchValue" title="검색단어" class="txt inpTxt common_imemode_active" type="text" value='<c:out value="${ srchMap.searchValue}"/>'>
					<button  title="검색" class="btnSearch" onClick="javascript:searchEvent()">검색</button>
				</div>
			</fieldset>
		</form>
	<!-- //게시판 검색 -->
	</section>
</div>
<!-- //게시판 상단 -->
<div class="board-text">
	<table>
		<caption>
			<span>게시물 리스트 -번호 제목 작성자 등록일 조회 첨부 제공</span>
		</caption>
		<colgroup>
			<col style="width:5%;" class="widS3">
			<col style="width:35%;" class="widS15">
			<col style="width:7%;" class="widS10">
			<col style="width:10%;" class="widS10">
			<col style="width:4%;" class="BD_tm_none">
			<col style="width:4%;" class="BD_tm_none">
		</colgroup>
		<thead>
			<tr>
				<th scope="col">게시판명</th>
				<th scope="col">제목</th>
				<th scope="col">작성자</th>
				<th scope="col">등록일</th>
				<th scope="col">조회</th>
				<th scope="col">첨부파일</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="ntt" items="${nttListPaging.list }" varStatus="status" >
				<c:set var="selUpperNtt" value=""/>
				<c:if test = "${ntt.upperNttNum  ne 0 && ntt.upperNttNum  ne null}">
					<c:set var="selUpperNtt" value="&upperNttNum=${ntt.upperNttNum }"/>
				</c:if>
				<tr>
					<td class="widS5" ><c:out value="${ntt.bbsSj }"/></td>
					<c:set var="domn" value="helpsc.cne.go.kr"/>
					<c:if test="${not empty ntt.linkUrl}">
						<c:set var="domn" value="${ntt.linkUrl}"/>
					</c:if>
					<td class="ta_c"><a href="https://<c:out value='${domn}'/>/${srchSysId}/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId}${selUpperNtt}" target="_blank"><c:out value="${ntt.nttSj }"/></a></td>
					<td class="widS5"><c:out value="${ntt.regNm }"/></td>
					<td><fmt:formatDate value="${ntt.regDt}" pattern="yyyy.MM.dd"/></td>
					<td class="BD_tm_none"><c:out value="${ntt.nttRdcnt }"/></td>
					<td class="BD_tm_none">
						<c:if test="${ntt.fileChk gt 0 || ntt.fileChk2 gt 0}">
							<img src="/images/sch/co/na/down_icon.gif" alt="첨부파일">
						</c:if>
					</td>
				</tr>
			</c:forEach>
		</tbody>
	</table>
</div>
${nttListPaging.pageTag }
<form name="nttListtForm" id="nttListtForm" method="post"></form>
<p class="ar">
	
	<a href="javascript:" class="btn ar btn_dark backBtn">돌아가기</a>
</p> 
<script type="text/javascript">

	//취소
	$(document).on("click", ".backBtn", function() {
		$("#nttListtForm").attr("action","/${ctx}/sb/sbscrb/selectSbscrbInfo.do").submit();
	});

	//검색
	function searchEvent() {
	    $("#srchForm").attr('action', "/<c:out value="${ctx}"/>/sb/sbscrb/selectNttListByMber.do").submit();
	}
</script>
