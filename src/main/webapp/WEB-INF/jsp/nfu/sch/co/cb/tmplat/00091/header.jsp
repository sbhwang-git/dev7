<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
                    <header>
						<h1><a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&srchClasYear=<c:out value="${clubYear}"/>">
							${clubSysNm} ${clubGradeNm} ${clubHmpgNm}
							<br>
							<span class="pc_blue">동아리홈페이지에 오신것을 환영</span><span>합니다.</span>
						</a></h1>  
						
                
						<div class="top_menu">
							<c:import url="/sub/sch/common/club/commonClubIncInputBasicInfo.jsp"/>
							<c:import url="/sub/sch/common/club/commonClubIncHeader.jsp"/>
						</div>
					</header>
