<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:if test="${ctx ne 'dreameon'}">
	<style>
		div[class*='tbl_st'] > table .mTit {display: none;position: relative;min-width: 4rem;text-align: left;font-weight: 600;color: #000;}
	</style>
</c:if>

<script type="text/javascript">
// 행정 api 링크 이동
function goUrlLink(domn, sysId, menuId, nttSn) {
	const retUrl = encodeURIComponent("https://"+domn+"/"+sysId+"/na/ntt/selectNttInfo.do?mi="+menuId+"&nttSn="+nttSn+"");
 	const url = "https://"+domn+"/"+sysId+"/apiChkLogin.do?retUrl=" + retUrl;
 	window.open(url, "_blank");
}
</script>

<form id="myAnswerListForm" name="myAnswerListForm" method="post">
	<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>">
	
	<c:import url="/WEB-INF/jsp/nfu/sch/ad/mp/tab.jsp">
		<c:param name="tabTy" value="5" />
	</c:import>
	
	<c:if test="${ctx eq 'dreameon'}">
		<div class="portal_brd_top">
       		<ul class="brd_total">
           		<li>전체게시글 <span><strong><c:out value="${empty myAnswerListPaging.totalCoComma ? 0 : myAnswerListPaging.totalCoComma}"/></strong>건</span></li>
           		<li>현재 페이지 <span><strong><c:out value="${empty myAnswerListPaging.currPage ? 0 : myAnswerListPaging.currPage}"/></strong>/<c:out value="${empty myAnswerListPaging.totalPage ? 0 : myAnswerListPaging.totalPage}"/></span></li>
			</ul>
       	</div>
	</c:if>
	<c:if test="${ctx ne 'dreameon'}">
		<div class="boardTop">
       		<div class="board_total">
           		<span>전체게시글 <strong class="pc_blue"><c:out value="${empty myAnswerListPaging.totalCoComma ? 0 : myAnswerListPaging.totalCoComma}"/></strong>건</span>&nbsp;
           		<span>현재 페이지 <strong class="pc_blue"><c:out value="${empty myAnswerListPaging.currPage ? 0 : myAnswerListPaging.currPage}"/></strong>/<c:out value="${empty myAnswerListPaging.totalPage ? 0 : myAnswerListPaging.totalPage}"/></span>
			</div>
		</div>
	</c:if>
	
	<!-- 댓글 스크랩 리스트 -->
	<c:if test="${ctx eq 'dreameon'}">
		<c:set var="tblCls" value="tbl_list tbl_st" />
	</c:if>
	<c:if test="${ctx ne 'dreameon'}">
		<c:set var="tblCls" value="board-text tbl_st" />
	</c:if>
	<div class="<c:out value='${tblCls}'/>">
		<table>
			<caption>
				<span><c:out value="${menuTitle}"/> 나의 댓글 리스트 - 작성게시판 게시물제목 등록일 제공</span>
			</caption>
			<colgroup>
				<col style="width:7%;">
				<col style="width:30%;">
				<col>
				<col style="width:15%;">
				<col style="width:13%;">
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>게시물</th>
					<th>댓글내용</th>
					<th>등록일</th>
					<th></th>
				</tr>
			</thead>
			<tbody>
				<c:set var="currIdx" value="${myAnswerListPaging.maxIdx }" />
				<c:if test="${not empty myAnswerListPaging.list}">
					<c:forEach var="list" items="${myAnswerListPaging.list }" varStatus="status">
					<c:choose>
						<c:when test="${not empty list.urlLink}">
							<c:set var="sysMain" value="https://${list.sysDomn}/main.do" />
						</c:when>
						<c:otherwise>
							<c:set var="sysMain" value="/${list.sysId}/main.do" />
							<c:set var="urlLink" value="/${list.sysId}/na/ntt/selectNttInfo.do?mi=${list.menuId}&nttSn=${list.nttSn}&bbsId=${list.bbsId}" />
						</c:otherwise>
					</c:choose>
					<tr>
						<td class="modNone"><c:out value="${currIdx}" /></td>
						<td>
							<em class="mTit">게시물</em>
							[<c:out value="${list.sysNm}" />]&nbsp;<c:out value="${list.nttSj}" /></td>
						<td>
							<em class="mTit">댓글내용</em>
							<c:choose>
								<c:when test="${fn:length(list.answerCn) > 20}">
									<c:out value="${fn:substring(list.answerCn, 0, 20)}..." escapeXml="false" />
								</c:when>
								<c:otherwise>
									<c:out value="${list.answerCn}" escapeXml="false" />
								</c:otherwise>
							</c:choose>
						</td>
						<td>
							<em class="mTit">등록일</em>
							<c:out value="${list.answerRegDt}" />
						</td>
		                	
						<td>
							<c:if test="${ctx eq 'dreameon'}">
								<span class="form_btns">
									<c:if test="${param.path_se eq 'org'}">
										<a href="javascript:void(0)" onclick="goUrlLink('<c:out value='${list.sysDomn}'/>', '<c:out value='${list.sysId}'/>', '<c:out value='${list.menuId}'/>', '<c:out value='${list.nttSn}'/>')" class="portal_btn1 portal_blue" title="<c:out value='${list.nttSj}'/> 나의 댓글 바로가기">바로가기</a>
									</c:if>
									<c:if test="${param.path_se ne 'org'}">
										<c:set var="urlLink" value="/${list.sysId}/na/ntt/selectNttInfo.do?mi=${list.menuId}&nttSn=${list.nttSn}&bbsId=${list.bbsId}" />
										<a href="<c:out value="${urlLink }"/>" class="portal_btn1 portal_blue" title="<c:out value='${list.nttSj}'/> 나의 댓글 바로가기" target="_blank">바로가기</a>
									</c:if>
								</span>
							</c:if>
							<c:if test="${ctx ne 'dreameon'}">
								<div class="ar mgt10">
									<a href="<c:out value="${urlLink }"/>" class="portal_btn1 portal_blue" title="<c:out value='${list.nttSj}'/> 나의 댓글 바로가기" target="_blank">바로가기</a>
<%-- 									<button type="button" class="btn btn_blue" onclick="window.open('/<c:out value='${ctx}'/>/na/ntt/selectNttInfo.do?mi=<c:out value='${list.menuId}'/>&nttSn=<c:out value='${list.nttSn}'/>&bbsId=<c:out value='${list.bbsId}'/>')" title="<c:out value='${list.nttSj}'/> 나의 댓글 바로가기">바로가기</button> --%>
								</div>
							</c:if>
						</td> 
					</tr>
					<c:set var="currIdx" value="${currIdx-1 }" />
					</c:forEach>
				</c:if>
				<c:if test="${empty myAnswerListPaging.list}">
					<tr>
						<td colspan="5">등록된 댓글이 없습니다.</td>
					</tr>
				</c:if>
			</tbody>
		</table>
	</div>
	<!-- //댓글 스크랩 리스트 -->
</form>

<!-- 페이징 -->
<c:out value="${myAnswerListPaging.pageTag }" escapeXml="false" />
<!-- //페이징 -->
