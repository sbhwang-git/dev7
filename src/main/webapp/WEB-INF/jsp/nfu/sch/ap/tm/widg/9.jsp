<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="listNm" value="RSwidgDetailList${sysWidgId }" />

                <div class="widget9_M_link02 widgDetail">
                    <h2 class="hid">바로가기</h2>
                    <ul>
                    	<c:forEach var="itm" items="${requestScope[listNm] }" varStatus="status">
	                        <li class="link02_${status.count}"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" target="${itm.sysWidgDetailTrgt }"><span>${itm.sysWidgDetailNm}</span></a></li>
	                    </c:forEach>
                    </ul>
                </div>