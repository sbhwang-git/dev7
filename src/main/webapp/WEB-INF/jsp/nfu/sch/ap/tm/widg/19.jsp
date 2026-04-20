<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="listNm" value="RSwidgDetailList${sysWidgId }" />

						<!-- 바로가기04 -->
						<div class="widget19_M_link04 widgDetail">
							<ul>
								<c:forEach var="itm" items="${requestScope[listNm] }" varStatus="status">
		                        <li class="link_0${status.count}"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" target="${itm.sysWidgDetailTrgt }"><span>${itm.sysWidgDetailNm}</span></a></li>
		                    	</c:forEach>
							</ul>
						</div>
						<!-- //바로가기04 -->