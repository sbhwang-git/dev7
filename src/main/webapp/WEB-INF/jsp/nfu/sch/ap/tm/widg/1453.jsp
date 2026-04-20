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

<div class="gallery00419">
     <h2 class="heading">${infoData.sysWidgDetailNm }</h2>
     <div class="list_box">
         <ul>
         	<c:forEach var="ntt" items="${nttList }" varStatus="status1">
				<c:if test="${status1.index lt 2 }">
					<li><a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${infoData.menuId }">
						<div class="img"><img src="${ntt.flpth}" alt="${ntt.nttSj}"></div>
						<p >${ntt.nttSj}</p>
					</a></li>
				</c:if>
			</c:forEach>
         </ul>
     </div>
 </div>
 <a href="/${ctx }/na/ntt/selectNttList.do?mi=${infoData.menuId }&bbsId=${infoData.bbsId}" class="btn_more btnTy2"><img src="/images/sch/template/00419/main/00419_btn_more2.png" alt=""><em class="hid">포토갤러리 더보기</em></a>
