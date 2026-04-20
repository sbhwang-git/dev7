<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="listNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="data" value="${requestScope[listNm] }" />

						<!-- 바로가기05 -->
						<div class="widget20_M_link05 widgDetail">
							<ul>
								<li class="link_01"><a href="${data.sysWidgDetailUrl}" target="${data.sysWidgDetailTrgt }">${data.sysWidgDetailNm}</a></li>
							</ul>
						</div>
						<!-- //바로가기05 -->
