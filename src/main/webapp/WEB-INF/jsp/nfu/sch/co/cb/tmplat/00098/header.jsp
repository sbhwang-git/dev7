<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

                    <header>
						<h1>
							<a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&srchClasYear=<c:out value="${clubYear}"/>">
							${clubSysNm}
							<span class="school_year">
							${clubGradeNm} ${clubHmpgNm}
							</span>
							</a>
							<p class="date">동아리장 <b><c:out value="${clubMberNm}"/></b></p>
						</h1>
						
						<div class="top_menu">
							<c:import url="/sub/sch/common/club/commonClubIncInputBasicInfo.jsp"/>
							<c:import url="/sub/sch/common/club/commonClubIncHeader_no93.jsp"/>
						</div>
				</header>
