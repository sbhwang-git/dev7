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


		<!--포토앨범 -->
		<div class="gallery051">
                	<c:set var="nttNm" value="RSnttList${infoData.sysWidgDetailSn}" />
                	<c:set var="nttList" value="${requestScope[nttNm] }" />
                	<c:set var="classOn" value="" />
                	<c:set var="classCurrent" value="" />
                	
                	<h2>${infoData.sysWidgDetailNm }</h2>
                	  <div class="gall_box">
                	
                    	<c:forEach var="ntt" items="${nttList }" varStatus="status1">
		                    	<c:if test="${status1.index eq 0}">
			                    	<div class="gall_top">
											<li>
												<a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${infoData.menuId }">
												<p class="img"><img src="${ntt.flpth}" alt="${ntt.nttSj}"></p>
												<dl>
													<dt>${ntt.nttSj}</dt>
													<dd class="txt"><c:out value="${ntt.nttCn}"/></dd>
													<dd class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></dd>
												</dl>
												</a>
											</li>
			  						</div>
		  						</c:if>
	  						</c:forEach>
	  						
	  						<div class="gall_list">
		  						<ul>
		  						<c:forEach var="ntt" items="${nttList }" varStatus="status1">
			  						<c:if test="${status1.index gt 0 && status1.index lt 3}">
				  							<li>
				  							<a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${infoData.menuId }">${ntt.nttCn}<span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></span></a>
				  							</li>
			                    	</c:if>
		                   		 </c:forEach>	
		  						</ul>
                    		</div>
                        <a href="/${ctx }/na/ntt/selectNttList.do?mi=${infoData.menuId }&bbsId=${infoData.bbsId}" class="btn_more" title="더보기"><span>${infoData.sysWidgDetailNm } 더보기</span></a>
                        </div> 
		</div>
		<!-- //포토앨범 --> 