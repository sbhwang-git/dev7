<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

                    <header>
						<h1>
							<a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId=<c:out value="${clubHmpgId}"/>">
							${clubSysNm}
							<span class="school_year">
							 ${clubHmpgNm}
							</span>
							</a>
						</h1>
						
						<div class="top_menu">
							<c:import url="/sub/sch/common/club/commonClubIncInputBasicInfo.jsp"/>
							<c:import url="/sub/sch/common/club/commonClubIncHeader_no00131.jsp"/>
						</div>
						<p class="login_user">
							동아리장 <span><c:out value="${clubMberNm}" /></span>
						</p>
				</header>
