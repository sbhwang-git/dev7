<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="detailNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="dataNm" value="RSdietList${requestScope[detailNm].sysWidgDetailSn }" />
<c:set var="dataList" value="${requestScope[dataNm] }" />

					<div class="widget14_meal_menu widgDetail">
                    <h2>${requestScope[detailNm].sysWidgDetailNm }</h2>
                    <div class="meal_box">
                    <c:forEach var="diet" items="${dataList }" varStatus="status">
                    <c:if test="${diet.dietOrdr eq 1}">
                    <p class="kcal">${diet.dietTy } ${diet.dietCal } kal</p>
                    <p class="meal_list">${diet.dietCn }</p>
                    <span class="imgBg"><img src="${diet.fileStreCours }" alt="식단이미지"></span>
                    </c:if>
                    </c:forEach>
                    </div>
                    <a href="#" class="btn_more" title="더보기">더보기</a> <span class="imgBg"><img src="/images/sch/template/00004/main/ico_meal.png" alt=""></span> </div>