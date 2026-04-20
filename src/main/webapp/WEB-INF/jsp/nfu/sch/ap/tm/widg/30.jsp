<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="listNm" value="RSwidgDetailList${sysWidgId }" />

						<!-- 바로가기04 -->
							<h2>e-정보시스템</h2>
							<ul>
								<c:forEach var="itm" items="${requestScope[listNm] }" varStatus="status">
		                        <li class="link${status.count}"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }">
		                        	<span><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" target="${itm.sysWidgDetailTrgt }"></span>
		                        	<dl>
		                        		<dt>${itm.textData1}</dt>
		                        		<dd>${itm.textData2}</dd>
		                        	</dl>
		                        </a></li>
		                    	</c:forEach>
							</ul>
						<!-- //바로가기04 -->