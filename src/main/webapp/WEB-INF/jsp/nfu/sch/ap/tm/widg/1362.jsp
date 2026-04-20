<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="RSwidgInfoNm" value="RSwidgInfo${sysWidgId }" />
<c:set var="RSwidgInfoData" value="${requestScope[RSwidgInfoNm] }" />
<!-- 다건 -->
<c:set var="listNm" value="RSwidgDetailList${sysWidgId }" />
<c:set var="listData" value="${requestScope[listNm] }" />
<!-- 단건 -->
<c:set var="infoNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="infoData" value="${requestScope[infoNm] }" />
<!-- 팝업 -->
<c:set var="popListNm" value="RSpopList${infoData.sysWidgDetailSn }" />
<c:set var="popZList" value="${requestScope[popListNm] }" />
<!-- 단건 게시판 게시물 -->
<c:set var="nttListNm" value="RSnttList${infoData.sysWidgDetailSn}" />
<c:set var="nttListData" value="${requestScope[nttListNm] }" />

<c:set var="nttNm" value="RSnttList${infoData.sysWidgDetailSn}" />
<c:set var="nttList" value="${requestScope[nttNm] }" />

<div class="gallery00410">
	<div class="tit_wrap">
	    <h2 class="heading"><span>${infoData.sysWidgDetailNm }</span></h2>
	    <a href="/${ctx }/na/ntt/selectNttList.do?mi=${infoData.menuId }&bbsId=${infoData.bbsId}" class="btn_more"><em class="hid">포토갤러리 더보기</em></a>
	</div>
	<div class="list_box">
		<ul>
			<c:forEach var="ntt" items="${nttList }" varStatus="status1">
				<c:if test="${status1.index lt 1 }">
					<li>
						<a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${infoData.menuId }">
						<p class="img"><img src="${ntt.flpth}" alt="${ntt.nttSj}"></p>
						<div class="txt">
							<p>${ntt.nttSj}</p>
						<span ><fmt:formatDate value="${ntt.regDt}" pattern="yyyy.MM.dd"/></span>
						</div>
					</a></li>
				</c:if>
			</c:forEach>
			<c:if test="${empty nttList}">
				<li class="no_data" ><p>데이터가 없습니다.</p></li>
			</c:if>
		</ul>
	</div>
</div>


