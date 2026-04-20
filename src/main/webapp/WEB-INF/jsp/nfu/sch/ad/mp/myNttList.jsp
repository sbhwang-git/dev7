<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:if test="${ctx ne 'dreameon'}">
	<style>
		div[class*='tbl_st'] > table .mTit {display: none;position: relative;min-width: 4rem;text-align: left;font-weight: 600;color: #000;}
	</style>
</c:if>

<script>
// 행정 api 링크 이동
function goUrlLink(domn, sysId, menuId, nttSn) {
	const retUrl = encodeURIComponent("https://"+domn+"/"+sysId+"/na/ntt/selectNttInfo.do?mi="+menuId+"&nttSn="+nttSn+"");
    const url = "https://"+domn+"/"+sysId+"/apiChkLogin.do?retUrl=" + retUrl;
    window.open(url, "_blank");
}
</script>

<form id="myNttListForm" name="myNttListForm" method="post">
	<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>">
	<input type="hidden" id="mi" name="mi" value="<c:out value="${mi }"/>">
	
	<c:import url="/WEB-INF/jsp/nfu/sch/ad/mp/tab.jsp">
		<c:param name="tabTy" value="2" />
	</c:import>
	
	<c:if test="${ctx eq 'dreameon'}">
		<div class="portal_brd_top">
			<ul class="brd_total">
           		<li>전체게시글 <span><strong><c:out value="${myNttListPaging.totalCoComma}"/></strong>건</span></li>
           		<li>현재 페이지 <span><strong><c:out value="${myNttListPaging.currPage}"/></strong>/<c:out value="${myNttListPaging.totalPage}"/></span></li>
			</ul>
		</div>
	</c:if>
	<c:if test="${ctx ne 'dreameon'}">
		<div class="boardTop">
       		<div class="board_total">
           		<span>전체게시글 <strong class="pc_blue"><c:out value="${empty myNttListPaging.totalCoComma ? 0 : myNttListPaging.totalCoComma}"/></strong>건</span>&nbsp;
           		<span>현재 페이지 <strong class="pc_blue"><c:out value="${empty myNttListPaging.currPage ? 0 : myNttListPaging.currPage}"/></strong>/<c:out value="${empty myNttListPaging.totalPage ? 0 : myNttListPaging.totalPage}"/></span>
			</div>
		</div>
     </c:if>
	
	<!-- 게시판 리스트 -->
	<c:if test="${ctx eq 'dreameon'}">
		<c:set var="tblCls" value="tbl_list tbl_st" />
	</c:if>
	<c:if test="${ctx ne 'dreameon'}">
		<c:set var="tblCls" value="board-text tbl_st" />
	</c:if>
	<div class="<c:out value='${tblCls}'/>">
		<table>
			<caption>
				<span><c:out value="${menuTitle}"/> 작성게시물 리스트 - 번호 작성게시판 게시물제목 등록일 바로가기 제공</span>
			</caption>
			<colgroup>
				<col style="width:5%;">
				<col style="width:19%;">
				<col style="width:14%;">
				<col>
				<col style="width:15%;">
				<col style="width:13%;">
			</colgroup>
			<thead>
				<tr>
					<th>번호</th>
					<th>학교명</th>
					<th>작성게시판</th>
					<th>제목</th>
					<th>등록일</th>
					<th>바로가기</th>
				</tr>
			</thead>
			<tbody>
				<c:set var="currIdx" value="${myNttListPaging.maxIdx }" />
				<c:if test="${not empty myNttListPaging.list}">
					<c:forEach var="ntt" items="${myNttListPaging.list }" varStatus="status" >
					<c:choose>
						<c:when test="${not empty ntt.urlLink}">
							<c:set var="sysMain" value="https://${ntt.sysDomn}/main.do" />
						</c:when>
						<c:otherwise>
							<c:set var="sysMain" value="/${ntt.sysId}/main.do" />
							<c:set var="urlLink" value="/${ntt.sysId}/na/ntt/selectNttInfo.do?mi=${ntt.menuId}&nttSn=${ntt.nttSn}&bbsId=${ntt.bbsId}" />
						</c:otherwise>
					</c:choose>
					<tr>
						<td class="modNone"><c:out value="${currIdx}" /></td>
						<td>
							<em class="mTit">학교명</em>
							<a href="<c:out value="${sysMain}"/>" title="<c:out value="${ntt.sysNm}"/> 홈페이지 바로가기" target="_blank"><c:out value="${ntt.sysNm}" /></a>
						</td>
						<td>
							<em class="mTit">작성게시판</em>
							<a href="<c:out value="${urlLink}"/>" title="<c:out value="${ntt.bbsSj}"/> 게시판 바로가기" target="_blank">
								<c:out value="${ntt.bbsSj}" />
							</a>
						</td>
						<td>
							<em class="mTit">제목</em>
							<a href="<c:out value="${urlLink}"/>" title="<c:out value="${ntt.nttSj}"/> 게시물 바로가기" target="_blank">
								<c:out value="${ntt.nttSj}" escapeXml="false" />
							</a>
						</td>
						<td>
							<em class="mTit">등록일</em>
							<c:out value="${ntt.regDt}" />
						</td>
						<td>
							<c:if test="${ctx eq 'dreameon'}">
								<span class="form_btns">
									<c:if test="${param.path_se eq 'org'}">
										<a href="javascript:void(0)" onclick="goUrlLink('<c:out value='${ntt.sysDomn}'/>', '<c:out value='${ntt.sysId}'/>', '<c:out value='${ntt.menuId}'/>', '<c:out value='${ntt.nttSn}'/>')" class="portal_btn1 portal_blue" title="<c:out value='${ntt.nttSj}'/> 게시물 바로가기">바로가기</a>
									</c:if>
									<c:if test="${param.path_se ne 'org'}">
										<a href="<c:out value="${urlLink}"/>" class="portal_btn1 portal_blue" title="<c:out value="${ntt.nttSj}"/> 게시물 바로가기" target="_blank">바로가기</a>
									</c:if>
								</span>
							</c:if>
							<c:if test="${ctx ne 'dreameon'}">
								<div class="ar mgt10">
									<a href="<c:out value="${urlLink}"/>" class="portal_btn1 portal_blue" title="<c:out value="${ntt.nttSj}"/> 게시물 바로가기" target="_blank">바로가기</a>
<%-- 									<button type="button" class="btn btn_blue" onclick="window.open('/<c:out value='${ctx}'/>/na/ntt/selectNttInfo.do?mi=<c:out value='${ntt.menuId}'/>&nttSn=<c:out value='${ntt.nttSn}'/>&bbsId=<c:out value='${ntt.bbsId}'/>')" title="<c:out value="${ntt.nttSj}"/> 게시물 바로가기">바로가기</button> --%>
								</div>
							</c:if>
						</td> 
					</tr>
					<c:set var="currIdx" value="${currIdx-1 }" />
					</c:forEach>
				</c:if>
				<c:if test="${empty myNttListPaging.list}">
					<tr>
						<td colspan="6">등록한 게시물이 없습니다.</td>
					</tr>
				</c:if>
			</tbody>
		</table>
	</div>
	<!-- //게시판 리스트 -->
</form>

<!-- 페이징 -->
<c:out value="${myNttListPaging.pageTag }" escapeXml="false" />
<!-- //페이징 -->
