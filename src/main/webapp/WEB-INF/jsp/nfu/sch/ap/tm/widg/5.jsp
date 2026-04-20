<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="listNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="data" value="${requestScope[listNm] }" />


                <div class="widget5_main_visual widgDetail">
                    <p><img src="${data.sysWidgDetailFlpth }" alt="${data.sysWidgDetailAlt }"></p>
                </div>