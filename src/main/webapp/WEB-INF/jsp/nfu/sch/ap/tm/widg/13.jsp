<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="infoNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="infoData" value="${requestScope[infoNm] }" />
<c:set var="nttNm" value="RSnttList${requestScope[infoNm].sysWidgDetailSn}" />
<c:set var="nttList" value="${requestScope[nttNm] }" />
                	
                <div class="widget13_gallery widgDetail">
                    <h2>${infoData.sysWidgDetailNm }</h2>
                    <p class="gall_info">우리들의 추억 어쩌고 저쩌고</p>
                    <ul class="gall_list">
                    	<c:forEach var="ntt" items="${nttList }" varStatus="status">
                    	<li><a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${infoData.menuId }">
                            <p class="img"><img src="${ntt.flpth }" alt=""></p>
                            <span class="txt">${ntt.nttSj }</span> <span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy.MM.dd"/></span></a></li>
                    	</c:forEach>
                    </ul>
                    <a href="/${ctx }/na/ntt/selectNttList.do?mi=${infoData.menuId }&bbsId=${infoData.bbsId}" class="btn_more" title="더보기">더보기</a> </div>