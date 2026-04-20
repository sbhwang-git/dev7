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
		
<div class="gallery00442">
	<h2><span>${infoData.sysWidgDetailNm }</span></h2>
	<ul class="list_box">
		<c:forEach var="ntt" items="${nttList }" varStatus="status1">
			<c:if test="${status1.index lt 2 }">
					<li class="item">
						<a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${infoData.menuId }">
							<div class="img">
								<img src="${ntt.flpth}" alt="${ntt.nttSj}">
							</div>
							<div class="txt">
								<strong>${ntt.nttSj}</strong>
								<span><c:out value="${ntt.nttCn}" escapeXml="false"/></span>
								<em class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy.MM.dd"/></em>
							</div>
						</a>
					</li>
			</c:if>
			 <c:if test="${empty nttList }"> 
				<li class="item no_data" ><p>데이터가 없습니다</p></li>
			</c:if>
		</c:forEach>
	</ul>
	<a href="/${ctx }/na/ntt/selectNttList.do?mi=${infoData.menuId }&bbsId=${infoData.bbsId}" class="btn_more"><em class="hid">포토갤러리 더보기</em></a>
</div>
