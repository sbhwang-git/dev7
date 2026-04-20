<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

				<header>
                 
					<h1>
						<a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&srchClasYear=<c:out value="${clubYear}"/>">
							<span class="schl_name">
								<c:out value="${clubSysNm}"/>
							</span>
								${clubGradeNm} ${clubHmpgNm}
							</a>
					</h1>
					
					<div class="top_menu">
						<div class="top_menu">
							<c:import url="/sub/sch/common/club/commonClubIncInputBasicInfo.jsp"/>
							<c:import url="/sub/sch/common/club/commonClubIncHeader_no84.jsp"/>
						</div>
					</div>
				</header>
