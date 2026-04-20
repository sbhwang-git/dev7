<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="infoNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="infoData" value="${requestScope[infoNm] }" />
<c:set var="nttNm" value="RSnttList${requestScope[infoNm].sysWidgDetailSn}" />
<c:set var="nttList" value="${requestScope[nttNm] }" />
                	
							<h2>SCNU<span>${infoData.sysWidgDetailNm }</span></h2>
							<ul class="gall_list">
								<c:forEach var="ntt" items="${nttList }" varStatus="status">
								<li>
									<a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${infoData.menuId }">
										<p class="img"><img src="${ntt.flpth }" alt="${ntt.nttSj }"></p>
			                            <dl>
			                                <dt>${ntt.nttSj}</dt>
			                                <dd class="date"><span class="day"><fmt:formatDate value="${ntt.regDt}" pattern="dd"/></span><span><fmt:formatDate value="${ntt.regDt}" pattern="YYYY.MM"/></span></dd>
			                            </dl>
									</a>
								</li>
								</c:forEach>
							</ul>
							<a href="/${ctx }/na/ntt/selectNttList.do?mi=${infoData.menuId }&bbsId=${infoData.bbsId}" class="btn_more">${infoData.sysWidgDetailNm } 더보기</a>
