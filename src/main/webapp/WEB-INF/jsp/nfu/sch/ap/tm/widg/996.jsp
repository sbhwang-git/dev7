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
<c:set var="detailNm" value="RSwidgDetailInfo${infoData.sysWidgDetailSn}" />
<c:set var="dataNm" value="RSdietList${infoData.sysWidgDetailSn}" />
<c:set var="dataList" value="${requestScope[dataNm] }" />
	<!-- 오늘의 식단 -->
  	<div class="meal_menu110">
			<c:choose>
				<c:when test="${empty dataList }">
					<h2>식단 제목</h2>
					<ul>
                    	<li class="no_Data">데이터가 없습니다.</li>
                   </ul>
				</c:when>
				<c:otherwise>
					<h2>${infoData.sysWidgDetailNm }</h2>
					<ul>
						<c:forEach var="diet" items="${dataList}" varStatus="status">
						<c:if test="${diet.dietOrdr eq 1}">
						<li>
						<dl>
		                  <dt class="kcal">${diet.dietTy} ${diet.dietCal } kal</dt>
		                  <dd class="meal_list">${diet.dietCn }</dd>
		                </dl>
			            </li>
			            </c:if>    
			            </c:forEach>
			         </ul>
				</c:otherwise>
			</c:choose>
			
			
	         <span class="imgBg"><img src="/images/sch/template/00310/main/110_meal_ico.png" alt="식단이미지"></span>
 			<c:choose>
				<c:when test="${!empty infoData.menuId }">
				 <a href="/${ctx }/dv/dietView/selectDietCalendarView.do?mi=${infoData.menuId}" class="btn_more" title="더보기">더보기</a>
				</c:when>
				<c:otherwise>
				 <a href="/${ctx }/dv/dietView/selectDietCalendarView.do" class="btn_more" title="더보기">더보기</a>
				</c:otherwise>
			</c:choose>
 	</div>  
	<!-- // 오늘의 식단 --> 
	
	
	
	
	<!-- 오늘의식단 -->
                        <div class="meal_menu110">
                            <p class="meal_info">nutrition</p>
                            <h2>오늘의 식단오늘의 식단오늘의 식단오늘의 식단오늘의 식단</h2>
                            <ul>
                                <li class="no_Data" style="display:none">데이터가 없습니다.</li>
                                <!-- display:block으로 하고 밑에 내용 지운 후 꼭 테스트 해볼 것 -->
                                <li>
                                    <dl>
                                        <dt class="kcal">중식 549.6 Kcal</dt>
                                        <dd class="meal_list">홍국쌀밥, 쇠고기미역국, 새송이호박볶음, 달걀야채말이, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기 </dd>
                                    </dl>
                                </li>
                                <li>
                                    <dl>
                                        <dt class="kcal">석식 549.6 Kcal</dt>
                                        <dd class="meal_list">홍국쌀밥, 쇠고기미역국, 새송이호박볶음, 달걀야채말이, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기 </dd>
                                    </dl>
                                </li>
                            </ul>
                            <span class="imgBg"><img src="images/sch/template/110/main/110_meal_ico.png" alt=""></span> <a href="#" class="btn_more" title="더보기"><span class="hid">더보기</span></a>
                        </div>
                        <!-- // 오늘의식단 -->
